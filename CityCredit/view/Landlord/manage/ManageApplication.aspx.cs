using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using DAL.Landlord;

namespace CitiCredit.view.Landlord.manage
{
    public partial class ManageApplication : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int OrderID;
            string TenantGroupId;
            try
            {
                OrderID = int.Parse(Request.QueryString["OrderID"].ToString());
                TenantGroupId = Request.QueryString["TenantGroupId"].ToString();
            }catch(Exception ex){
                Response.Write("ERROR IN VARIALBE");
                return;
            }
            if (OrderID ==0 || TenantGroupId ==""){
                Response.Write("ERROR IN VARIALBE");
                return;
            }

            ManageApplicationDALL mApp = new ManageApplicationDALL();
            mApp.CollectApplicant(TenantGroupId);
            mApp.ApplicationSave(mApp.ApplicationGet(OrderID));
            Response.Write("Create Application Complete");
        }
    }
}