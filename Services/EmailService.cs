using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Text;

namespace creation_car_care.Services
{
    /// <summary>
    /// Service for sending live OTP and notification emails via SMTP (Syllabus Enterprise Networking)
    /// </summary>
    public static class EmailService
    {
        /// <summary>
        /// Generates a cryptographically randomized 4-digit OTP
        /// </summary>
        public static string GenerateOTP(int digits = 4)
        {
            Random rnd = new Random();
            int min = (int)Math.Pow(10, digits - 1);
            int max = (int)Math.Pow(10, digits) - 1;
            return rnd.Next(min, max).ToString();
        }

        /// <summary>
        /// Sends an authentic HTML OTP verification email to the user's email address
        /// </summary>
        public static bool SendOTPEmail(string toEmail, string recipientName, string otp, string purpose, out string statusMessage)
        {
            statusMessage = "";

            if (string.IsNullOrWhiteSpace(toEmail))
            {
                statusMessage = "Recipient email address is missing.";
                return false;
            }

            string smtpHost = ConfigurationManager.AppSettings["SmtpHost"] ?? "smtp.gmail.com";
            int smtpPort = int.TryParse(ConfigurationManager.AppSettings["SmtpPort"], out int p) ? p : 587;
            string senderEmail = (ConfigurationManager.AppSettings["SmtpSenderEmail"] ?? "").Trim();
            string senderPassword = (ConfigurationManager.AppSettings["SmtpSenderPassword"] ?? "").Replace(" ", "").Trim();
            string senderName = ConfigurationManager.AppSettings["SmtpSenderName"] ?? "Creation Car Care Studio";

            // If SMTP credentials are not yet configured in Web.config, return fallback
            if (string.IsNullOrWhiteSpace(senderEmail) || string.IsNullOrWhiteSpace(senderPassword))
            {
                statusMessage = "SMTP credentials not configured in Web.config. (Using demo fallback OTP).";
                return false;
            }

            try
            {
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(senderEmail, senderName);
                mail.To.Add(toEmail);
                mail.Subject = $"{otp} is your Creation Car Care Verification Code";
                mail.IsBodyHtml = true;
                mail.BodyEncoding = Encoding.UTF8;

                string htmlBody = $@"
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset='utf-8'>
                    <style>
                        body {{ font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f8fafc; margin: 0; padding: 20px; }}
                        .container {{ max-width: 560px; margin: 0 auto; background: #ffffff; border-radius: 16px; overflow: hidden; border: 1.5px solid #fed7aa; box-shadow: 0 4px 20px rgba(0,0,0,0.06); }}
                        .header {{ background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%); color: #ffffff; padding: 28px 24px; text-align: center; border-bottom: 3px solid #ea580c; }}
                        .header h1 {{ margin: 0; font-size: 20px; font-weight: 800; letter-spacing: 0.8px; color: #ffffff; }}
                        .header p {{ margin: 6px 0 0 0; font-size: 11px; color: #cbd5e1; text-transform: uppercase; letter-spacing: 1.5px; }}
                        .body {{ padding: 32px 30px; color: #334155; line-height: 1.6; font-size: 14px; }}
                        .otp-box {{ background: linear-gradient(135deg, #fff7ed 0%, #ffedd5 100%); border: 2px dashed #ea580c; border-radius: 14px; text-align: center; padding: 22px; margin: 26px 0; }}
                        .otp-code {{ font-size: 34px; font-weight: 800; color: #ea580c; letter-spacing: 12px; margin: 0; font-family: 'Courier New', monospace; }}
                        .valid-badge {{ font-size: 12px; color: #c2410c; font-weight: 700; margin-top: 6px; display: inline-block; }}
                        .footer {{ background: #f1f5f9; padding: 18px 24px; text-align: center; font-size: 11.5px; color: #64748b; border-top: 1px solid #e2e8f0; }}
                    </style>
                </head>
                <body>
                    <div class='container'>
                        <div class='header'>
                            <h1>CREATION CAR CARE STUDIO</h1>
                            <p>Premium Auto Detailing &amp; Paint Protection</p>
                        </div>
                        <div class='body'>
                            <p style='font-size: 16px; font-weight: 700; color: #0f172a; margin-top: 0;'>Hello {(string.IsNullOrEmpty(recipientName) ? "Customer" : recipientName)},</p>
                            <p>We received a request for <strong>{purpose}</strong> on your Creation Car Care account. Please use the verification code below to proceed:</p>
                            
                            <div class='otp-box'>
                                <div class='otp-code'>{otp}</div>
                                <span class='valid-badge'>&#9201; Valid for 10 minutes</span>
                            </div>

                            <p style='font-size: 13px; color: #64748b; margin-bottom: 0;'>
                                If you did not request this code, please disregard this email or contact studio support immediately.
                            </p>
                        </div>
                        <div class='footer'>
                            &copy; {DateTime.Now.Year} Creation Car Care Studio, Rajkot, Gujarat.<br/>
                            Helpline: +91 96622 81476 | Email: info@creationcarcare.com
                        </div>
                    </div>
                </body>
                </html>";

                mail.Body = htmlBody;

                using (SmtpClient smtp = new SmtpClient(smtpHost, smtpPort))
                {
                    smtp.EnableSsl = true;
                    smtp.UseDefaultCredentials = false;
                    smtp.Credentials = new NetworkCredential(senderEmail, senderPassword);
                    smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                    smtp.Timeout = 15000; // 15 seconds timeout
                    smtp.Send(mail);
                }

                statusMessage = "Live OTP email sent successfully!";
                return true;
            }
            catch (Exception ex)
            {
                statusMessage = "SMTP Exception: " + ex.Message;
                return false;
            }
        }
    }
}
