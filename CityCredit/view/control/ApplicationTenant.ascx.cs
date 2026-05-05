using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace testWSDL_smartmove.Controls
{
    public partial class ApplicationTenant : System.Web.UI.UserControl
    {
        /*
         * if seleted package is
         *      ITM_CRPT    =       $14.95      'credit report
         *      ITM_CRCD    =       $15         'criminal Record
         *      ITM_ERPT    =       16.48       'Eviction Report
         */
        public event EventHandler deleteClick;

        const double ITM_CRPT = 14.95;
        const double ITM_CRCD = 15;
        const double ITM_ERPT = 16.48;

        #region  " Property member "
        private string _lastname;
        private string _firsttname;
        private string _DOB;
        private string _emailaddress;
        private string _applicantrole;
        private Boolean _Packagecreditreport;
        private Boolean _Packagecriminalrecord;
        private Boolean _Packageevictionreport;
        private double _packageamount;

        private int _tag;

        public string LastName
        {
            get
            {
                _lastname = txtfirstname.Text;
                return _lastname;
            }
            set
            {
                _lastname = value;
                txtlastname.Text = _lastname;
            }
        }
        public string firstname
        {
            get
            {
                _firsttname = txtfirstname.Text;
                return _firsttname;
            }
            set
            {
                _firsttname = value;
                txtlastname.Text = _firsttname;
            }
        }
        public string DOB
        {
            get
            {
                DateTime dt;
                if ((DateTime.TryParse(txtdatedob.Text,out dt)))
                {
                    _DOB = dt.Date.ToShortDateString();
                }
                return _DOB;
            }
            set
            {
                DateTime dt;
                if ((DateTime.TryParse(value, out dt)))
                {
                    txtdatedob.Text = dt.Date.ToShortDateString();
                }
                else
                {
                    txtdatedob.Text = "";
                }
            }
        }
        public string EmailAddress
        {
            get
            {
                if (txtemailaddress1.Text == txtemailaddress2.Text)
                {
                    _emailaddress = txtemailaddress1.Text;
                }
                else
                {
                    _emailaddress = "";
                }
                return _emailaddress;
            }
            set
            {
                _emailaddress = value;
                txtlastname.Text = _emailaddress;
            }
        }
        public string ApplicantRole
        {
            get
            {
                if (rndApplicantRole1.Checked == true)
                {
                    _applicantrole = "applicant";
                }
                else if (rndApplicantRole2.Checked == true)
                {
                    _applicantrole = "cosigner";
                }
                else if (rndApplicantRole1.Checked == false && rndApplicantRole2.Checked == false)
                {
                    _applicantrole = "";
                }
                return _applicantrole;
            }

        }
        public Boolean PackageCreditReport
        {
            get
            {
                _Packagecreditreport = chckPackage1.Checked;
                return _Packagecreditreport;
            }
        }
        public Boolean PackageCriminalRecord
        {
            get
            {
                _Packagecriminalrecord = chckPackage2.Checked;
                return _Packagecriminalrecord;
            }
        }
        public Boolean PackageEvictionReport
        {
            get
            {
                _Packageevictionreport = chckPackage3.Checked;
                return _Packageevictionreport;
            }
            set
            {
                if (value == true)
                {
                    td_dob1.Visible = true;
                    td_dob2.Visible = true;
                }
                else
                {
                    td_dob1.Visible = false;
                    td_dob2.Visible = false;
                }
            }
        }
        public double PackageAmount
        {
            get
            {
                _packageamount = getPackageCmputation();
                return _packageamount;
            }
        }

        public int Tag
        {
            get
            {

                return _tag;
            }
            set
            {
                _tag = value;
            }
        }
        #endregion

        #region " methon / function member "
        private double getPackageCmputation()
        {
            //disable package
            chckPackage1.Enabled = false;
            chckPackage2.Enabled = false;
            chckPackage3.Enabled = false;
            panLoading.Visible = true;
            //disable package

            double priceValue = 0 ;

            if (PackageCreditReport  == true)
            {
                priceValue += ITM_CRPT;
            }
            if (PackageCriminalRecord==true)
            {
                priceValue += ITM_CRCD;
            }
            if (PackageEvictionReport == true)
            {
                priceValue += ITM_ERPT;
            }

            //disable package
            chckPackage1.Enabled = true;
            chckPackage2.Enabled = true;
            chckPackage3.Enabled = true;
            panLoading.Visible = false;
            //disable package
            return priceValue;
        }
        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            PackageEvictionReport = chckPackage3.Checked;
        }

        protected void chckPackage_CheckedChanged(object sender, EventArgs e)
        {

            lblpackageamount.Text = PackageAmount + "";
            if(sender.Equals(chckPackage3)){
                PackageEvictionReport = chckPackage3.Checked;
            }
        }

        protected void cmddelete_Click(object sender,  EventArgs e)
        {

            if (deleteClick != null)
            {

                deleteClick(this, e);
                this.Parent.Controls.Remove(this);
            }
        }

        protected void calendardob_SelectionChanged(object sender, EventArgs e)
        {
            txtdatedob.Text = calendardob.SelectedDate.ToShortDateString();
        }
    }
}