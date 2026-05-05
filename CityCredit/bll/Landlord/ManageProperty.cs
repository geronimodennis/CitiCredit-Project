using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;

using CitiCredit.wsGateway;

using BLL.entity;
using DAL.Security;
using DAL.Landlord;


namespace BLL.Landlord
{
    public class CreatePropertyBLL
    {
        public IList<PropertyQuestion> getPropertyQuestion()
        {
            IList<PropertyQuestion> lst = new List<PropertyQuestion>();
            ManagePropertyDAL CPD = new ManagePropertyDAL();
            lst = CPD.getPropertyQuestion(-1);
            return lst;
        }
    }
}