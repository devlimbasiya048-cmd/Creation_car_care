using System;
using System.Data.SqlClient;
using creation_car_care.Services;

namespace creation_car_care
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        string connString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=CreationCarCareDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSendOTP_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtEmailOrMobile.Text))
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Please enter Email or Mobile number!";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string qry = "SELECT Email, FullName FROM Users WHERE Email = @Email OR MobileNumber = @Email";
                    using (SqlCommand cmd = new SqlCommand(qry, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", txtEmailOrMobile.Text.Trim());
                        con.Open();
                        using (SqlDataReader dr = cmd.ExecuteReader())
                        {
                            if (dr.Read())
                            {
                                string targetEmail = dr["Email"]?.ToString();
                                string fullName = dr["FullName"]?.ToString();

                                // Clear registration sessions if any exist to avoid conflicts
                                Session.Remove("RegEmail");
                                Session.Remove("RegFullName");
                                Session.Remove("RegPassword");
                                Session.Remove("RegMobile");

                                // Generate real dynamic 4-digit OTP
                                string otp = EmailService.GenerateOTP(4);

                                // Send live OTP email
                                string statusMsg;
                                bool sent = EmailService.SendOTPEmail(targetEmail, fullName, otp, "Password Reset", out statusMsg);

                                // Store password reset details and OTP in Session
                                Session["ResetEmail"] = targetEmail;
                                Session["IsResetFlow"] = true;
                                Session["GeneratedOTP"] = otp;
                                Session["OTPEmailSent"] = sent;

                                // Thread-safe redirect to VerifyOTP.aspx
                                Response.Redirect("VerifyOTP.aspx", false);
                                Context.ApplicationInstance.CompleteRequest();
                            }
                            else
                            {
                                lblMsg.ForeColor = System.Drawing.Color.Red;
                                lblMsg.Text = "Email or Mobile number not found!";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Error: " + ex.Message;
            }
        }
    }
}