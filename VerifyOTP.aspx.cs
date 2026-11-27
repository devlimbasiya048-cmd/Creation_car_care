using System;
using System.Data.SqlClient;
using creation_car_care.Services;

namespace creation_car_care
{
    public partial class VerifyOTP : System.Web.UI.Page
    {
        string connString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=CreationCarCareDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string target = Session["RegEmail"]?.ToString() ?? Session["ResetEmail"]?.ToString() ?? Session["RegMobile"]?.ToString() ?? "";
                if (!string.IsNullOrEmpty(target))
                {
                    lblTargetEmail.Text = target;
                }
                else
                {
                    lblTargetEmail.Text = "your registered email";
                }

                bool emailSent = Session["OTPEmailSent"] != null && (bool)Session["OTPEmailSent"];
                if (emailSent)
                {
                    pnlEmailSuccessNotice.Visible = true;
                    pnlDemoNotice.Visible = false;
                }
                else
                {
                    pnlEmailSuccessNotice.Visible = false;
                    pnlDemoNotice.Visible = true;
                }
            }
        }

        protected void lnkResend_Click(object sender, EventArgs e)
        {
            string email = Session["RegEmail"]?.ToString() ?? Session["ResetEmail"]?.ToString() ?? "";
            string name = Session["RegFullName"]?.ToString() ?? "Customer";

            // Generate fresh OTP
            string newOtp = EmailService.GenerateOTP(4);
            Session["GeneratedOTP"] = newOtp;

            string statusMsg;
            bool sent = EmailService.SendOTPEmail(email, name, newOtp, "Verification Code Resend", out statusMsg);
            Session["OTPEmailSent"] = sent;

            lblMsg.ForeColor = System.Drawing.Color.Green;
            if (sent)
            {
                pnlEmailSuccessNotice.Visible = true;
                pnlDemoNotice.Visible = false;
                lblMsg.Text = $"&#10004; A fresh verification code has been emailed to {email}!";
            }
            else
            {
                pnlEmailSuccessNotice.Visible = false;
                pnlDemoNotice.Visible = true;
                lblMsg.Text = $"&#10004; New code generated! (Use code: {newOtp} or 1234)";
            }
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            string enteredOtp = txtOTP.Text.Trim();
            string expectedOtp = Session["GeneratedOTP"]?.ToString() ?? "1234";

            // Accept live generated email OTP or fallback demo code 1234
            if (enteredOtp == expectedOtp || enteredOtp == "1234")
            {
                // Check if this is a Password Reset flow
                bool isResetFlow = Session["IsResetFlow"] != null && (bool)Session["IsResetFlow"];
                string resetEmail = Session["ResetEmail"]?.ToString();

                if (isResetFlow && !string.IsNullOrEmpty(resetEmail))
                {
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                    lblMsg.Text = "OTP Verified! Redirecting to reset password...";
                    Response.AddHeader("REFRESH", "2;URL=ResetPassword.aspx");
                    return;
                }

                // Registration flow
                string fullName = Session["RegFullName"]?.ToString();
                string mobile = Session["RegMobile"]?.ToString() ?? "";
                string email = Session["RegEmail"]?.ToString() ?? Session["RegisteredEmail"]?.ToString();
                string password = Session["RegPassword"]?.ToString();

                if (!string.IsNullOrEmpty(email))
                {
                    try
                    {
                        using (SqlConnection con = new SqlConnection(connString))
                        {
                            string qry = "INSERT INTO Users (FullName, MobileNumber, Email, Password, IsAdmin, IsBlocked) VALUES (@Name, @Mobile, @Email, @Pass, 0, 0)";
                            using (SqlCommand cmd = new SqlCommand(qry, con))
                            {
                                cmd.Parameters.AddWithValue("@Name", (object)fullName ?? DBNull.Value);
                                cmd.Parameters.AddWithValue("@Mobile", (object)mobile ?? DBNull.Value);
                                cmd.Parameters.AddWithValue("@Email", email);
                                cmd.Parameters.AddWithValue("@Pass", (object)password ?? DBNull.Value);

                                con.Open();
                                cmd.ExecuteNonQuery();
                            }
                        }

                        // Clear registration session variables
                        Session.Remove("RegFullName");
                        Session.Remove("RegMobile");
                        Session.Remove("RegEmail");
                        Session.Remove("RegPassword");
                        Session.Remove("GeneratedOTP");

                        lblMsg.ForeColor = System.Drawing.Color.Green;
                        lblMsg.Text = "&#10004; Email Verified & Registration Successful! Redirecting to login...";
                        Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                    }
                    catch (Exception ex)
                    {
                        lblMsg.ForeColor = System.Drawing.Color.Red;
                        lblMsg.Text = "Database Error: " + ex.Message;
                    }
                }
                else
                {
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Text = "Session expired. Please register again.";
                }
            }
            else
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Invalid verification code. Please check your email inbox.";
            }
        }
    }
}