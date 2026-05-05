using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

namespace CitiCredit.Landlord
{
    public partial class OrderCreditReport : System.Web.UI.Page
    {
        string orderId = String.Empty;
               
        protected void Page_Load(object sender, EventArgs e)
        {
            lblErrorMessage.Text = "--- Testing ---";

            if (!IsPostBack)
            {               
               
            }
        }

        protected void sqlProperty_OnSelecting(Object sender, SqlDataSourceCommandEventArgs e)
        {
            MembershipUser User = Membership.GetUser(Session["UserName"].ToString());
            string UserID = User.ProviderUserKey.ToString();
            System.Data.Common.DbCommand command = e.Command;
            command.Parameters["@UserId"].Value = UserID;
        }

        protected void sqlAddTenant_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            System.Data.Common.DbCommand command = e.Command;
            orderId = command.Parameters["@OrderId"].Value.ToString();
        }

        protected void fmvAddTenant_ItemInserting(object sender, FormViewInsertEventArgs e)
        {
            //e.Values["DateAdded"] = DateTime.Now;
            Page.Validate();
            if (Page.IsValid == true)
            {
                //lblErrorMessage.Text = "Page is Valid!";
                MembershipUser User = Membership.GetUser(Session["UserName"].ToString());
                Guid guid = (Guid)User.ProviderUserKey;
                e.Values["UserId"] = guid;
                e.Values["TenantPhoneNo"] = ((TextBox)fmvAddTenant.FindControl("txtTenantPhoneNo1")).Text + "-" + ((TextBox)fmvAddTenant.FindControl("txtTenantPhoneNo2")).Text +
                   "-" + ((TextBox)fmvAddTenant.FindControl("txtTenantPhoneNo3")).Text;
                e.Values["TenantSSNo"] = ((TextBox)fmvAddTenant.FindControl("txtTenantSSN1")).Text + "-" + ((TextBox)fmvAddTenant.FindControl("txtTenantSSN2")).Text +
                   "-" + ((TextBox)fmvAddTenant.FindControl("txtTenantSSN3")).Text;
                e.Values["TenantDOB"] = ((TextBox)fmvAddTenant.FindControl("txtTenanttDOB1")).Text + "-" + ((TextBox)fmvAddTenant.FindControl("txtTenanttDOB2")).Text +
                   "-" + ((TextBox)fmvAddTenant.FindControl("txtTenanttDOB3")).Text;
            }
            else
            {
                lblErrorMessage.Text = "Some required fields are empty.";
                e.Cancel = true;
            }
        }

        protected void fmvAddTenant_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            // occurred during the update operation.
            if (e.AffectedRows > 0)
            {
                // Display a confirmation message.
                //fmvAddProperty.FooterText = "Data Successfully Inserted";
                lblErrorMessage.Text = "Data Successfully Inserted";
                //Response.Redirect("~/view/Manage/ManageApplication.aspx?orderId=" + orderId);
            }
            else
            {
                // Insert the code to handle the exception.
                if (e.Exception != null)
                {
                    //fmvAddProperty.FooterText = e.Exception.Message;
                    lblErrorMessage.Text = e.Exception.Message;
                }

                // Use the ExceptionHandled property to indicate that the 
                // exception is already handled.
                e.ExceptionHandled = true;
                e.KeepInInsertMode = true;
            }
        }        
    }
}