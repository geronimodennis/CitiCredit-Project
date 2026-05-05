using System;
using CitiCredit.wsGateway;

using DAL.Landlord;

namespace CitiCredit.view.Landlord.manage
{
    public partial class ManageProperty : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Gateway ws = new Gateway();

            string propertyid = Request.QueryString["propertyId"];
            int int_propertyid = 0;

            if (propertyid == null || propertyid== "") {
                Response.Write("error in url param");
                return;
            }else{

            }

            int_propertyid = int.Parse(propertyid);
            ManagePropertyDAL mp = new ManagePropertyDAL();
            Property_entity prop_en  = mp.PropertyGet(int_propertyid);
            mp.PropertySave(prop_en);
            Response.Write("Create Property Complete");
        }
    }
}