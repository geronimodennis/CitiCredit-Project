using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

using CitiCredit.wsGateway;
namespace DAL.Landlord
{
    public class Property_entity
    {
        private int _PropertyID;
        private Property _smProperty;

        public int PropertyID
        {
            get
            {
                return _PropertyID;
            }
            set
            {
                _PropertyID = value;
            }
        }
        public Property smProperty
        {
            get
            {
                return _smProperty;
            }
            set
            {
                _smProperty = value;
            }
        }
        public Property_entity()
        {

        }
        public  Property_entity(int newPropertyID, Property newsmProperty)
        {
            _PropertyID = newPropertyID;
            _smProperty = newsmProperty;
        }

    }
}