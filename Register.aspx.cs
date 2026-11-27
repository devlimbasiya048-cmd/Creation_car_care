using System;
using System.Data.SqlClient;
using creation_car_care.Services;

namespace creation_car_care
{
    public partial class Register : System.Web.UI.Page
    {
        string connString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=CreationCarCareDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Verify ASP.NET Validation Controls validity
            if (!Page.IsValid)
            {
                return;
            }

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string mobile = txtMobile.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(fullName) || string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(mobile) || string.IsNullOrWhiteSpace(password))
            {
                lblError.Text = "Please fill in all required fields.";
                return;
            }

            try
            {
                // Verify if Email or Mobile is already registered in Users table
                using (SqlConnection con = new SqlConnection(connString))
                {
                    string checkQry = "SELECT COUNT(*) FROM Users WHERE Email = @Email OR MobileNumber = @Mobile";
                    using (SqlCommand cmd = new SqlCommand(checkQry, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Mobile", mobile);
                        con.Open();
                        int exists = Convert.ToInt32(cmd.ExecuteScalar());

                        if (exists > 0)
                        {
                            lblError.Text = "This Email or Mobile number is already registered! Please login.";
                            return;
                        }
                    }
                }

                // Generate authentic random 4-digit OTP
                string otp = EmailService.GenerateOTP(4);

                // Attempt to send live verification email to user's registered inbox
                string statusMsg;
                bool isEmailSent = EmailService.SendOTPEmail(email, fullName, otp, "Account Registration", out statusMsg);

                // Clear any previous conflicting sessions
                Session.Remove("IsResetFlow");
                Session.Remove("ResetEmail");

                // Save registration details & generated OTP in Session (State Management)
                Session["RegFullName"] = fullName;
                Session["RegEmail"] = email;
                Session["RegMobile"] = mobile;
                Session["RegPassword"] = password;
                Session["GeneratedOTP"] = otp;
                Session["OTPEmailSent"] = isEmailSent;

                Response.Redirect("VerifyOTP.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                lblError.Text = "Error: " + ex.Message;
            }
        }
    }
}
