using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Web.Configuration;
using System.Data.SqlClient;

namespace CitiCredit.Account
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            RegisterUser.ContinueDestinationPageUrl = Request.QueryString["ReturnUrl"];
            lblErrorMessage.Text = "--- Testing ---";

            TextBox txtTerms = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtTerms");
            string terms = "Put text or ---\n" +
                "wordings here";
            txtTerms.Text = terms;
        }

        protected void RegisterUser_CreatingUser(object sender, LoginCancelEventArgs e)
        {
            Page.Validate();
            if (Page.IsValid == true)
            {
                //lblErrorMessage.Text = "Page is Valid!";
            }
            else
            {
                lblErrorMessage.Text = "Some required fields are empty.";
                e.Cancel = true;
            }
        }

        protected void RegisterUser_CreatedUser(object sender, EventArgs e)
        {            
            //FormsAuthentication.SetAuthCookie(RegisterUser.UserName, false /* createPersistentCookie */);
            string continueUrl = RegisterUser.ContinueDestinationPageUrl;
            if (String.IsNullOrEmpty(continueUrl))
            {
                continueUrl = "~/view/";
            }

            //
            TextBox UserName = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("UserName");
            MembershipUser User = Membership.GetUser(UserName.Text);
            Guid guid = (Guid)User.ProviderUserKey;
            TextBox txtFirstName = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtFirstName");
            TextBox txtLastName = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtLastName");
            TextBox txtPhone = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtPhone");
            TextBox txtExt = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtExt");
            TextBox txtStreet = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtStreet");
            TextBox txtCity = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtCity");
            TextBox txtState = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtState");
            TextBox txtZipCode = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtZipCode");
            TextBox txtCreditCardAcct = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtCreditCardAcct");
            TextBox txtExpDate = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtExpDate");
            TextBox txtCW = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtCW");
            TextBox txtBillingAddress = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtBillingAddress");
            TextBox txtBillingCity = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtBillingCity");
            TextBox txtBillingState = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtBillingState");
            TextBox txtBillingZipCode = (TextBox)RegisterUser.CreateUserStep.ContentTemplateContainer.FindControl("txtBillingZipCode");

            //
            string connectionString = WebConfigurationManager.ConnectionStrings["mainconnection"].ConnectionString;
            SqlConnection con = new SqlConnection(connectionString);           
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;
            cmd.CommandText = "Register";
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@UserId", guid.ToString());
            cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
            cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
            cmd.Parameters.AddWithValue("@PhoneNo", txtPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@Ext", txtExt.Text == null ? DBNull.Value : (object)txtExt.Text.Trim());
            cmd.Parameters.AddWithValue("@StreetAddress", txtStreet.Text.Trim());
            cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
            cmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
            cmd.Parameters.AddWithValue("@Zip", txtZipCode.Text.Trim());
            cmd.Parameters.AddWithValue("@CreditCard", txtCreditCardAcct.Text.Trim());
            cmd.Parameters.AddWithValue("@ExpDate", txtExpDate.Text.Trim());
            cmd.Parameters.AddWithValue("@CW", txtCW.Text.Trim());
            cmd.Parameters.AddWithValue("@BillingAddress", txtBillingAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@CityCC", txtBillingCity.Text == null ? DBNull.Value : (object)txtBillingCity.Text.Trim());
            cmd.Parameters.AddWithValue("@StateCC", txtBillingState.Text == null ? DBNull.Value : (object)txtBillingState.Text.Trim());
            cmd.Parameters.AddWithValue("@ZipCode", txtBillingZipCode.Text == null ? DBNull.Value : (object)txtBillingZipCode.Text.Trim());

            string test = HttpContext.Current.User.Identity.Name;

            bool result = false;
            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                result = true;
            }
            catch (SqlException err)
            {       
                string errorMsg = err.ToString();
                lblErrorMessage.Text = errorMsg;
                //Membership.DeleteUser(HttpContext.Current.User.Identity.Name, true);
                //throw new ApplicationException("Data error.");
            }
            finally
            {
                con.Close();
            }

            if (result)
            {
                Roles.AddUserToRole(UserName.Text, "Landlord");
                lblErrorMessage.Text = "Registration Successful";
                Response.Redirect(continueUrl);  
            }                     
        }

    }
}
