using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Web.Security;

namespace CitiCredit.Landlord
{
    public partial class AddProperty : System.Web.UI.Page
    {
        string propertyId = String.Empty;
        
        protected void Page_Load(object sender, EventArgs e)
        {
            lblErrorMessage.Text = "--- Testing ---";
        }

        protected void sqlAddProperty_Inserted(object sender, SqlDataSourceStatusEventArgs e)
        {
            System.Data.Common.DbCommand command = e.Command;
            propertyId = command.Parameters["@PropertyId"].Value.ToString();
        }

        protected void fmvAddProperty_ItemInserting(object sender, FormViewInsertEventArgs e)
        {
            //e.Values["DateAdded"] = DateTime.Now;
            Page.Validate();
            if (Page.IsValid == true)
            {
                //lblErrorMessage.Text = "Page is Valid!";
                MembershipUser User = Membership.GetUser(Session["UserName"].ToString());
                Guid guid = (Guid)User.ProviderUserKey;
                e.Values["UserId"] = guid;
                e.Values["PhoneNo"] = ((TextBox)fmvAddProperty.FindControl("txtPhoneNo1")).Text + ((TextBox)fmvAddProperty.FindControl("txtPhoneNo2")).Text +
                     ((TextBox)fmvAddProperty.FindControl("txtPhoneNo3")).Text;
            }
            else
            {
                lblErrorMessage.Text = "Some required fields are empty.";
                e.Cancel = true;
            }
        }

        protected void fmvAddProperty_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            // occurred during the update operation.
            if (e.AffectedRows > 0)
            {
                // Display a confirmation message.
                //fmvAddProperty.FooterText = "Data Successfully Inserted";
                lblErrorMessage.Text = "Data Successfully Inserted";
                Response.Redirect("~/view/Landlord/manage/ManageProperty.aspx?propertyId=" + propertyId);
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

        protected void fmvAddProperty_PageIndexChanging(object sender, FormViewPageEventArgs e)
        {

        }
       
    }
}