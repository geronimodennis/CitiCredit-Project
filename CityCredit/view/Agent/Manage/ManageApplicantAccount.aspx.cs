using System;
using System.Text;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.IO;

using DAL.Agent;
namespace CitiCredit.view.Agent.Manage
{
    public partial class ManageApplicantAccount : System.Web.UI.Page
    {
       static IList<Applicant_entity> ilst = new List<Applicant_entity>();
       int currentIndex = 0;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                ilst = new List<Applicant_entity>();
                ilst.Add(new Applicant_entity("sample@sample.com", "dennis", "S", "lastname", 1234567890, 123, "1234 main street", "citi", "LA", 12345, Convert.ToDateTime("10/10/1987")));
                ilst.Add(new Applicant_entity("sample2@sample.com", "Ivy", "S", "lastname", 1234567890, 123, "1234 main street", "citi", "LA", 12345, Convert.ToDateTime("10/10/1987")));
                ilst.Add(new Applicant_entity("sample3@sample.com", "Jonalyn", "S", "lastname", 1234567890, 123, "1234 main street", "citi", "LA", 12345, Convert.ToDateTime("10/10/1987")));

                grdApplicant.DataSource = ilst;
                grdApplicant.DataBind();
            }
            //register script

            foreach (GridViewRow row in grdApplicant.Rows)
            {
                Button createSMAccount = (Button)row.Cells[0].Controls[0];
                Button TagAsCreated = (Button)row.Cells[1].Controls[0];

                Applicant_entity ae = (Applicant_entity)ilst[row.RowIndex];
                createSMAccount.Attributes.Add("onClick", "onSelectButton('" + ae.toURLParameterString() + "')");
                if (!Page.IsPostBack)
                {
                    TagAsCreated.Enabled = false;
                }
            }
            //End register script
        }

        protected void grdApplicant_DataBinding(object sender, EventArgs e)
        {
            Response.Write(currentIndex .ToString());
            currentIndex++;
        }

        protected void grdApplicant_RowCommand1(object sender, GridViewCommandEventArgs e)
        {
            Response.Write(e.CommandName );
            int index = int.Parse(e.CommandArgument.ToString());
            Button createSMAccount = (Button)grdApplicant.Rows[index].Cells[0].Controls[0];
            Button TagAsCreated = (Button)grdApplicant.Rows[index].Cells[1].Controls[0];

            if (e.CommandName.Equals("Select"))
            {
                createSMAccount.Enabled=false;
                TagAsCreated.Enabled = true;
                grdApplicant.Rows[index].CssClass = "creatinSMAccoun";
            }
            else
            {
                Response.Write("select 222");
            }
        }
    }
}   