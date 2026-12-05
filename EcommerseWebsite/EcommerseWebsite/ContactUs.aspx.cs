using System;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Web.UI;


namespace EcommerseWebsite
{
    public partial class ContactUs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            string name = txtName.Text;
            string email = txtEmail.Text;
            string subject = txtSubject.Text;
            string body = txtMessage.Text;

            try
            {
                SendEmail2(
                    name,
                    "crochetfinds5@gmail.com",
                    "cgss avfy vzkr rejw",
                    "Crochet Finds",
                    "crochetfinds5@gmail.com",
                    subject,
                    "<b>Name:</b> " + name +
                    "<br/><b>Email:</b> " + email +
                    "<br/><b>Message:</b> " + body
                );

                lblStatus.Text = "Your message has been sent successfully!";
                lblStatus.ForeColor = System.Drawing.Color.Green;

                txtName.Text = "";
                txtEmail.Text = "";
                txtSubject.Text = "";
                txtMessage.Text = "";
            }
            catch (Exception)
            {
                lblStatus.Text = "Unable to send your message. Please try again.";
                lblStatus.ForeColor = System.Drawing.Color.Red;
            }
        }
        public static void SendEmail2(string yourName, string yourGmailUserName, string yourGmailPassword, string toName, string toEmail, string subject, string body)
        {
            string to = toEmail; //To address
            string from = yourGmailUserName; //From address

            MailMessage message = new MailMessage(from, to);

            string mailbody = body;
            message.Subject = subject;
            message.Body = mailbody;
            message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;

            SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp

            System.Net.NetworkCredential basicCredential1 =
                new System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);

            client.EnableSsl = true;
            client.UseDefaultCredentials = false;
            client.Credentials = basicCredential1;

            try
            {
                client.Send(message);
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}