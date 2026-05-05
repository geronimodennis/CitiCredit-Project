using System;
using System.Security.Cryptography;
using System.Text;
using System.Configuration;

using CitiCredit.wsGateway;

namespace DAL.Security
{
    class securityParameter
    {
        public void  citiCredit()
        {
            //constructor
        }

        private string GatewayID{
            get{
                return ConfigurationManager.AppSettings["gatewayID"].ToString();
            }
        }
        private string SecurityKey
        {
            get
            {
                return ConfigurationManager.AppSettings["securityKey"].ToString();
            }
        }

        public string GetSignature(string GatewayID, string SecurityKey, string CreationTime)
        {
            string sSig_Raw;
            HMACSHA1 objHMACSHA1;
            sSig_Raw = GatewayID + CreationTime;
            objHMACSHA1 = new HMACSHA1(UTF8Encoding.ASCII.GetBytes(SecurityKey));
            return Convert.ToBase64String(objHMACSHA1.ComputeHash(UTF8Encoding.ASCII.GetBytes(sSig_Raw.ToCharArray())));
        }

        public Gateway setSecurityHeader()
        {
            Gateway ws = new Gateway();
            ws.KeySecurityHeaderValue = new KeySecurityHeader();
            ws.KeySecurityHeaderValue.Owner = GatewayID;
            ws.KeySecurityHeaderValue.CreateTime = ws.GetUTCTime().ToString();
            ws.KeySecurityHeaderValue.HashKey = GetSignature(GatewayID, SecurityKey, ws.KeySecurityHeaderValue.CreateTime);
            
            return  ws;

        }

    }
}
