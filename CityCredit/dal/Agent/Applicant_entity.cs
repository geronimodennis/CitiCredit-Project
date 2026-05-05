using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Text;
using System.Configuration;

namespace DAL.Agent
{
    public class Applicant_entity
    {
        private string _lastname;
        private string _MiddleName;
        private string _Firstame;
        private int _PhoneNumber;
        private int _PhoneExtention;
        private String _Street;
        private String _City;
        private string _State;
        private int _Zip;
        private DateTime _DOB;
        private string _EmailAddress;

        public string LastName
        {
            get { return _lastname; }
            set { _lastname = value; }


        }
        public string MiddleName
        {
            get { return _MiddleName; }
            set { _MiddleName = value; }
        }
        public string FirstName
        {
            get { return _Firstame; }
            set { _Firstame = value; }
        }
        public int PhoneNumber
        {
            get { return _PhoneNumber; }
            set { _PhoneNumber = value; }
        }
        public int PhoneExtention
        {
            get { return _PhoneExtention; }
            set { _PhoneExtention = value; }
        }
        public string Street
        {
            get { return _Street; }
            set { _Street = value; }
        }
        public string City
        {
            get { return _City; }
            set { _City = value; }
        }
        public string State
        {
            get { return _State; }
            set { _State = value; }
        }
        public int Zip
        {
            get { return _Zip; }
            set { _Zip = value; }
        }
        public DateTime DOB
        {
            get { return _DOB; }
            set { _DOB = value; }
        }
        public String EmailAddress
        {
            get { return _EmailAddress; }
            set { _EmailAddress = value; }
        }
        public string toURLParameterString()
        {
            StringBuilder urlParam = new StringBuilder();
            /*Role=Renter
             * &UEmail=test@test.com
             * &UFirstName=Joe
             * &UMiddleName=Bob
             * &ULastName=Smith
             * &UPhone=1234567890
             * &UPhoneExtn=12345
             * &UStreet=444 S. Test Ln.
             * &UCity=Denver
             * &UState=CO
             * &UZip=12345
             * &UDOB=01/15/1970*/
            urlParam.Append(ConfigurationManager.AppSettings["smCreateAccountURL"].ToString());
            urlParam.Append("Role=Renter");
            urlParam.Append("&UEmail=" + EmailAddress);
            urlParam.Append("&UFirstName=" + FirstName);
            urlParam.Append("&UMiddleName=" + MiddleName);
            urlParam.Append("&ULastName=" + LastName);
            urlParam.Append("&UPhone=" + PhoneNumber);
            urlParam.Append("&UPhoneExtn=" + PhoneExtention);
            urlParam.Append("&UStreet=" + Street);
            urlParam.Append("&UCity=" + _City);
            urlParam.Append("&UState=" + State);
            urlParam.Append("&UZip=" + Zip);
            urlParam.Append("&UDOB=" + DOB.ToShortDateString());
            return urlParam.ToString() ;
        }
        public Applicant_entity() : this("", "", "", "", 0, 0, "", "", "", 0,new DateTime()) { }
        public Applicant_entity( string UEmail,
            string UFirstName,
            string UMiddleName,
            string ULastName,
            int UPhone,
            int UPhoneExtn,
            string UStreet,
            string UCity,
            string UState,
            int UZip,
            DateTime UDOB
            ){
                EmailAddress = UEmail;
                FirstName = UFirstName;
                MiddleName = UMiddleName;
                LastName = ULastName;
                PhoneNumber = UPhone;
                PhoneExtention = UPhoneExtn;
                Street = UStreet;
                City = UCity;
                State = UState;
                Zip = UZip;
                DOB = UDOB;
        }
    } 
}