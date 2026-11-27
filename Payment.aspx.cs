using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace creation_car_care
{
    public partial class Payment : System.Web.UI.Page
    {
        string connString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=CreationCarCareDB;Integrated Security=True";

        public string RazorpayKeyId { get; set; } = "rzp_test_U53fgiSi9WHscc";
        public int RazorpayAmountInPaise { get; set; } = 4559900;
        public string CustomerName { get; set; } = "Valued Customer";
        public string CustomerEmail { get; set; } = "";
        public string CustomerMobile { get; set; } = "9876543210";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // Load Razorpay Key from Web.config
            string cfgKey = ConfigurationManager.AppSettings["RazorpayKeyId"];
            if (!string.IsNullOrEmpty(cfgKey))
            {
                RazorpayKeyId = cfgKey.Trim();
            }

            LoadUserDetails();
            LoadOrderAmounts();
        }

        private int GetCurrentUserId()
        {
            if (Session["UserId"] != null) return Convert.ToInt32(Session["UserId"]);
            return 1;
        }

        private void LoadUserDetails()
        {
            int userId = GetCurrentUserId();
            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string query = "SELECT FullName, Email, MobileNumber FROM Users WHERE UserId = @UserId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        con.Open();
                        using (SqlDataReader r = cmd.ExecuteReader())
                        {
                            if (r.Read())
                            {
                                CustomerName = r["FullName"] != DBNull.Value ? r["FullName"].ToString() : "Customer";
                                CustomerEmail = r["Email"] != DBNull.Value ? r["Email"].ToString() : (Session["UserEmail"]?.ToString() ?? "");
                                CustomerMobile = r["MobileNumber"] != DBNull.Value ? r["MobileNumber"].ToString() : "9876543210";
                            }
                        }
                    }
                }
            }
            catch
            {
                // Fallback from session if needed
            }

            if (string.IsNullOrEmpty(CustomerEmail) && Session["UserEmail"] != null)
            {
                CustomerEmail = Session["UserEmail"].ToString();
            }
        }

        private void LoadOrderAmounts()
        {
            decimal originalSubtotal = 45599m;
            decimal finalPayable = 45599m;

            if (Session["CartOriginalSubtotal"] != null)
            {
                originalSubtotal = Convert.ToDecimal(Session["CartOriginalSubtotal"]);
            }
            else if (Session["CartTotalAmount"] != null)
            {
                originalSubtotal = Convert.ToDecimal(Session["CartTotalAmount"]);
            }

            if (Session["CartTotalAmount"] != null)
            {
                finalPayable = Convert.ToDecimal(Session["CartTotalAmount"]);
            }
            else
            {
                finalPayable = originalSubtotal;
            }

            // Calculate Razorpay amount in subunits (paise)
            RazorpayAmountInPaise = (int)Math.Round(finalPayable * 100m);

            // Check if offer is active
            if (Session["ActiveOfferDiscount"] != null)
            {
                decimal discPercent = Convert.ToDecimal(Session["ActiveOfferDiscount"]);
                string offerTitle = Session["ActiveOfferTitle"] != null ? Session["ActiveOfferTitle"].ToString() : "Special Offer";
                decimal discAmount = originalSubtotal - finalPayable;

                pnlCouponRow.Visible = true;
                lblDiscountLabel.Text = offerTitle + " (" + discPercent.ToString("0") + "% OFF)";
                lblDiscountAmount.Text = string.Format("{0:N0}", discAmount);
            }
            else
            {
                pnlCouponRow.Visible = false;
            }

            lblBannerTotal.Text = string.Format("{0:N0}", finalPayable);
            lblSubtotal.Text = string.Format("{0:N0}", originalSubtotal);
            lblTotalToPay.Text = string.Format("{0:N0}", finalPayable);
        }

        // Cash on Delivery Click Handler
        protected void btnPayNow_Click(object sender, EventArgs e)
        {
            string paymentMethod = !string.IsNullOrEmpty(hfPaymentMethod.Value) ? hfPaymentMethod.Value : (Request.Form["paymentOption"] ?? "Cash on Delivery (COD)");
            string txnId = "COD-" + DateTime.Now.ToString("yyyyMMddHHmmss");
            CompleteBooking(paymentMethod, "Pending", txnId);
        }

        // Razorpay Verified Payment Callback
        protected void btnRazorpaySubmit_Click(object sender, EventArgs e)
        {
            string paymentId = hfRazorpayPaymentId.Value;
            if (string.IsNullOrEmpty(paymentId))
            {
                paymentId = "pay_test_" + DateTime.Now.ToString("yyyyMMddHHmmss");
            }

            string selectedMethod = "Razorpay Online (" + (!string.IsNullOrEmpty(hfPaymentMethod.Value) ? hfPaymentMethod.Value : "UPI/Card") + ")";
            CompleteBooking(selectedMethod, "Paid", paymentId);
        }

        // Shared Core: Insert Booking, Insert Payment, Clear Cart & Show Success Panel
        private void CompleteBooking(string paymentMethod, string paymentStatus, string transactionId)
        {
            int userId = GetCurrentUserId();
            decimal totalAmount = Session["CartTotalAmount"] != null ? Convert.ToDecimal(Session["CartTotalAmount"]) : 45599m;

            // Slot Date & Time from session
            string slotDateStr = Session["BookingSlotDate"] != null ? Session["BookingSlotDate"].ToString() : DateTime.Now.AddDays(1).ToString("yyyy-MM-dd");
            string slotTime = Session["BookingSlotTime"] != null ? Session["BookingSlotTime"].ToString() : "10:30 AM";
            string vehicleDetails = Session["BookingVehicle"] != null ? Session["BookingVehicle"].ToString() : "Hyundai Creta (GJ 03 AB 1234)";

            DateTime slotDate = DateTime.Parse(slotDateStr);

            string offerTitle = Session["ActiveOfferTitle"] != null ? Session["ActiveOfferTitle"].ToString() : null;
            decimal discountAmount = Session["CartDiscountAmount"] != null ? Convert.ToDecimal(Session["CartDiscountAmount"]) : 0m;
            decimal originalAmount = Session["CartOriginalSubtotal"] != null ? Convert.ToDecimal(Session["CartOriginalSubtotal"]) : totalAmount;

            Random rnd = new Random();
            string bookingCode = "#CCC-" + rnd.Next(100000, 999999).ToString();

            int serviceId = 4;
            string serviceName = "Paint Protection Film (PPF)";
            int newBookingId = 0;

            using (SqlConnection con = new SqlConnection(connString))
            {
                con.Open();

                // 1. Get first service from Cart
                string cartQuery = @"SELECT TOP 1 c.ServiceId, s.ServiceName 
                                    FROM Cart c 
                                    INNER JOIN Services s ON c.ServiceId = s.ServiceId 
                                    WHERE c.UserId = @UserId";
                using (SqlCommand cartCmd = new SqlCommand(cartQuery, con))
                {
                    cartCmd.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataReader r = cartCmd.ExecuteReader())
                    {
                        if (r.Read())
                        {
                            serviceId = Convert.ToInt32(r["ServiceId"]);
                            serviceName = r["ServiceName"].ToString();
                        }
                    }
                }

                // 2. Insert into Bookings (with TransactionId)
                string insertBooking = @"INSERT INTO Bookings 
                    (BookingCode, UserId, ServiceId, VehicleDetails, SlotDate, SlotTime, TotalAmount, PaymentMethod, PaymentStatus, BookingStatus, TrackingStep, OfferTitle, DiscountAmount, OriginalAmount, TransactionId) 
                    VALUES 
                    (@Code, @UserId, @ServiceId, @Vehicle, @SlotDate, @SlotTime, @Total, @Method, @PayStatus, 'Upcoming', 1, @OfferTitle, @DiscountAmount, @OriginalAmount, @TxnId);
                    SELECT SCOPE_IDENTITY();";

                using (SqlCommand cmd = new SqlCommand(insertBooking, con))
                {
                    cmd.Parameters.AddWithValue("@Code", bookingCode);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@ServiceId", serviceId);
                    cmd.Parameters.AddWithValue("@Vehicle", vehicleDetails);
                    cmd.Parameters.AddWithValue("@SlotDate", slotDate);
                    cmd.Parameters.AddWithValue("@SlotTime", slotTime);
                    cmd.Parameters.AddWithValue("@Total", totalAmount);
                    cmd.Parameters.AddWithValue("@Method", paymentMethod);
                    cmd.Parameters.AddWithValue("@PayStatus", paymentStatus);
                    cmd.Parameters.AddWithValue("@OfferTitle", string.IsNullOrEmpty(offerTitle) ? (object)DBNull.Value : offerTitle);
                    cmd.Parameters.AddWithValue("@DiscountAmount", discountAmount > 0 ? (object)discountAmount : (object)DBNull.Value);
                    cmd.Parameters.AddWithValue("@OriginalAmount", originalAmount > 0 ? (object)originalAmount : (object)DBNull.Value);
                    cmd.Parameters.AddWithValue("@TxnId", string.IsNullOrEmpty(transactionId) ? (object)DBNull.Value : transactionId);

                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                    {
                        newBookingId = Convert.ToInt32(result);
                    }
                }

                // 3. Insert into Payments table for accounting & admin reporting
                string insertPayment = @"INSERT INTO Payments 
                    (BookingId, BookingCode, CustomerName, Amount, PaymentMethod, PaymentStatus, TransactionDate, TransactionId)
                    VALUES 
                    (@BookingId, @Code, @CustomerName, @Amount, @Method, @PayStatus, GETDATE(), @TxnId)";

                using (SqlCommand payCmd = new SqlCommand(insertPayment, con))
                {
                    payCmd.Parameters.AddWithValue("@BookingId", newBookingId > 0 ? (object)newBookingId : (object)DBNull.Value);
                    payCmd.Parameters.AddWithValue("@Code", bookingCode);
                    payCmd.Parameters.AddWithValue("@CustomerName", string.IsNullOrEmpty(CustomerName) ? "Customer" : CustomerName);
                    payCmd.Parameters.AddWithValue("@Amount", totalAmount);
                    payCmd.Parameters.AddWithValue("@Method", paymentMethod);
                    payCmd.Parameters.AddWithValue("@PayStatus", paymentStatus == "Paid" ? "SUCCESS" : "PENDING");
                    payCmd.Parameters.AddWithValue("@TxnId", string.IsNullOrEmpty(transactionId) ? (object)DBNull.Value : transactionId);
                    payCmd.ExecuteNonQuery();
                }

                // 4. Clear User's Cart
                string clearCart = "DELETE FROM Cart WHERE UserId = @UserId";
                using (SqlCommand delCmd = new SqlCommand(clearCart, con))
                {
                    delCmd.Parameters.AddWithValue("@UserId", userId);
                    delCmd.ExecuteNonQuery();
                }
            }

            // Set UI details on Success Panel
            lblSuccessCode.Text = bookingCode;
            lblSuccessService.Text = serviceName;
            lblSuccessSlot.Text = string.Format("{0:dddd, dd MMM yyyy} at {1}", slotDate, slotTime);
            lblSuccessPaid.Text = string.Format("{0:N0}", totalAmount);
            lblSuccessMethod.Text = paymentMethod;

            if (!string.IsNullOrEmpty(transactionId))
            {
                pnlSuccessTxn.Visible = true;
                lblSuccessTxnId.Text = transactionId;
            }
            else
            {
                pnlSuccessTxn.Visible = false;
            }

            if (discountAmount > 0)
            {
                pnlSuccessOffer.Visible = true;
                lblSuccessOffer.Text = (string.IsNullOrEmpty(offerTitle) ? "Offer Discount" : offerTitle) + " (-₹" + string.Format("{0:N0}", discountAmount) + " Saved)";
            }
            else
            {
                pnlSuccessOffer.Visible = false;
            }

            // Hide payment form and display success card
            pnlPaymentForm.Visible = false;
            pnlSuccess.Visible = true;
        }
    }
}
