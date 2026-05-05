using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

namespace CitiCredit.Utilities
{
    public partial class TestPage1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Roles.RoleExists("SiteAdmin"))
                Roles.CreateRole("SiteAdmin");
            if (!Roles.RoleExists("Webmaster"))
                Roles.CreateRole("Webmaster");
            if (!Roles.RoleExists("Agent"))
                Roles.CreateRole("Agent");
            if (!Roles.RoleExists("Tester"))
                Roles.CreateRole("Tester");
            if (!Roles.RoleExists("Landlord"))
                Roles.CreateRole("Landlord");
        }
    }
}