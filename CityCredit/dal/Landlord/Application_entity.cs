using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

using CitiCredit.wsGateway;

namespace DAL.Landlord
{
    public class Application_entity 
    {
        private int _OrderID;          //our ApplicationID
        private Application _Application = new Application();   

        public int OrderID{
            get{

                return _OrderID;
            }
            set{
                _OrderID = value;
            }
        }
        public Application Application {
            get{
                return _Application;
            }
            set{
                _Application = value;
            }
        }
    }
}