using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

namespace CityCredit.Landlord
{
    public partial class OrderCreditReportGroup : System.Web.UI.Page
    {
        string tenantGroupId = String.Empty;
        string orderId = String.Empty;

        protected void Page_Load(object sender, EventArgs e)
        {           
            if (!IsPostBack)
            {               
                Session["TenantGroupId"] = System.Guid.NewGuid().ToString();
                // tenantGroupId = System.Guid.NewGuid().ToString();
                //tenantGroupId = "cb895053-eeb9-461a-8698-0c1b4400bcbb";
                lblErrorMessage.Text = "--- Testing --- " + Session["TenantGroupId"].ToString();
            }
        }

        protected void sqlProperty_OnSelecting(Object sender, SqlDataSourceCommandEventArgs e)
        {
            MembershipUser User = Membership.GetUser(Session["UserName"].ToString());
            string UserID = User.ProviderUserKey.ToString();
            System.Data.Common.DbCommand command = e.Command;
            command.Parameters["@UserId"].Value = UserID;
        }

        protected void sqlShowOrders_OnSelecting(Object sender, SqlDataSourceCommandEventArgs e)
        {           
            System.Data.Common.DbCommand command = e.Command;
            command.Parameters["@TenantGroupId"].Value = Session["TenantGroupId"].ToString();
            //command.Parameters["@TenantGroupId"].Value = tenantGroupId;
        }

        protected void dtaTenant_DeleteCommand(object source, DataListCommandEventArgs e)
        {
            int id = (int)dtaTenant.DataKeys[e.Item.ItemIndex];
            sqlShowOrders.DeleteParameters["OrderId"].DefaultValue = id.ToString(); ;
            sqlShowOrders.Delete();
            dtaTenant.DataBind();
            updTenants.Update();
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
                e.Values["TenantGroupId"] = Session["TenantGroupId"].ToString();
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
                lblErrorMessage.Text = "Data Successfully Inserted";
                dtaTenant.DataBind();
                updTenants.Update();
                //Response.Redirect("~/Manage/ManageApplication.aspx?orderId=" + orderId);
            }
            else
            {
                // Insert the code to handle the exception.
                if (e.Exception != null)
                {                    
                    lblErrorMessage.Text = e.Exception.Message;
                }

                // Use the ExceptionHandled property to indicate that the 
                // exception is already handled.
                e.ExceptionHandled = true;
                e.KeepInInsertMode = true;
            }
        }

        protected void PlaceOrder_Click(object sender, EventArgs e)
        {
            Response.Write(Session["TenantGroupId"]);
            Response.Write(orderId);

            if (orderId == string.Empty){
                Response.Redirect("~/view/Landlord/manage/ManageApplication.aspx?TenantGroupId=" + Session["TenantGroupId"].ToString() + "&orderId=" + orderId);
            }
      }        

    }
}