using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using BLL.Landlord;
using BLL.entity;

namespace CitiCredit.Landlord
{
    public partial class CreateProperty : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack)
            {

                return;
            }

            CreatePropertyBLL cp = new CreatePropertyBLL();
            //IList<PropertyQuestion> list = cp.getPropertyQuestion();
            
            grdquestion.DataSource = cp.getPropertyQuestion();
            grdquestion.DataBind();

        }
        protected void cmdcreateproperty_Click(object sender, EventArgs e)
        {

        }
        protected void grdquestion_RowCreated(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                if (e.Row.DataItem == null)
                {
                    return;
                }

                PropertyQuestion pq = (PropertyQuestion)e.Row.DataItem;
                RadioButtonList radiolist = (RadioButtonList)e.Row.FindControl("OptionAns");

                IList<PropertyQuestionAnswerOption> lst = new List<PropertyQuestionAnswerOption>();
                for (int i = 0; i < pq.AnswerOptions.Count; i++)
                {
                    radiolist.Items.Add(new ListItem(
                        "<Strong>" + pq.AnswerOptions[i].AnswerText +"</Strong>-"+ pq.AnswerOptions[i].AnswerDescription.Split('(')[0] ,
                        pq.AnswerOptions[i].AnswerText
                        ));
                }
                //
            }
        }

        protected void grdquestion_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

    }
}