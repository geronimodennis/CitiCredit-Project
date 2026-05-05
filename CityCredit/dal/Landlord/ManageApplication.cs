using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

using System.Data;
using System.Data.SqlTypes;
using System.Data.SqlClient;

using DAL;
using DAL.common;
using DAL.Security;

using CitiCredit.wsGateway;

namespace DAL.Landlord
{
    public class ManageApplicationDALL
    {
        static int cntApplicantElement = 1;
        Applicant[] applicants;

        public Applicant[] CollectApplicant(string  TenantGroupID)
        {
            Array.Resize<Applicant>(ref applicants, cntApplicantElement);
            //applicants = new Applicant[cntApplicantElement];

            DataAccessHelper da = new DataAccessHelper();
            SqlConnection cn = new SqlConnection();
            SqlCommand cmd = new SqlCommand();
            SqlDataReader dr1;
            String SqlString = "";
                
            cn = da.connectionDB;
            cmd.Connection = cn;
            //select the application info from Order table
            SqlString = "select * from [Order] left join sm_Property on (sm_Property.propertyID = [Order].PropertyId) where orderID = @TenantGroupID";
            //add Parameters
            cmd.Parameters.Add("@TenantGroupID", SqlDbType.Char);
            //set parameters
            cmd.Parameters["@TenantGroupID"].Value = TenantGroupID;
            cmd.CommandText = SqlString;
            dr1 = cmd.ExecuteReader();

            while( dr1.Read()){
                applicants[cntApplicantElement-1] = new Applicant();
                applicants[cntApplicantElement - 1].EmailAddress = (string)dr1["TenantEmail"];
                cntApplicantElement++;
            }
            dr1.Close();
            return applicants;

        }

        public Application_entity ApplicationGet(int OrderID)     
        {
            Application_entity AppE = new Application_entity();

            Gateway ws = new Gateway();
            securityParameter sp = new securityParameter();

            DataAccessHelper da = new DataAccessHelper();
            SqlConnection cn = new SqlConnection();
            SqlCommand cmd = new SqlCommand();
            SqlDataReader dr1;

            String SqlString = "";

            cn = da.connectionDB;
            cmd.Connection = cn;
            //select the application info from Order table
            SqlString = "select * from [Order] left join sm_Property on (sm_Property.propertyID = [Order].PropertyId) where orderID = @OrderID";
            //add Parameters
            cmd.Parameters.Add("@OrderID", SqlDbType.Int);
            //set parameters
            cmd.Parameters["@OrderID"].Value = OrderID;
            cmd.CommandText = SqlString;
            dr1 = cmd.ExecuteReader();

            if (!dr1.HasRows){return null;} // escape if not found in database
                
            ws = sp.setSecurityHeader();
            dr1.Read();
            AppE.Application.PropertyID = (int)dr1["smPropertyID"];
            AppE.Application.UnitNumber = dr1["UnitNo"]+"";
            AppE.Application.Rent = (decimal)dr1["RentAmt"];
            AppE.Application.Deposit = (decimal)dr1["DepositAmt"];
            AppE.Application.LeaseTerm = (int)dr1["LeaseTerm"];

            AppE.Application.Applicants = applicants;
            //AppE.Application.Applicants[0] = new Applicant();
            //AppE.Application.Applicants[0].EmailAddress = (string)dr1["TenantEmail"];

            AppE.OrderID = OrderID; 
            return AppE;
        }

        public int ApplicationSave(Application_entity AppE)
        {
            string sqlString;
            int AffectedRow;
            DataAccessHelper da = new DataAccessHelper();
            SqlTransaction tran;
            SqlConnection cn = new SqlConnection();
            SqlCommand cmd = new SqlCommand();
            SqlDataReader dr1, dr2;

            Gateway ws = new Gateway();
            securityParameter sp = new securityParameter();

            cn = da.connectionDB;
            cmd.Connection = cn;
            sqlString = "select * from sm_Order where [OrderID] = @OrderID";

            cmd.CommandText = sqlString;
            cmd.Parameters.Add("@OrderID",SqlDbType.Int);
            cmd.Parameters["@OrderID"].Value = AppE.OrderID;
            dr2=cmd.ExecuteReader();

            sqlString = "";
            //if dr1.HasRows the update else insert
            if (dr2.HasRows){
                sqlString = "update sm_Order set ApplicationID=@ApplicationID where OrderID=@OrderID";
            }
            else{
                sqlString = "insert into sm_Order (OrderID,ApplicationID)values(@OrderID,@ApplicationID) ";
            }
            dr2.Close();

            ws = sp.setSecurityHeader();
            AppE.Application = ws.ApplicationSave(AppE.Application);
            cmd.Parameters.Add("@ApplicationID",SqlDbType.Int);
            cmd.Parameters["@ApplicationID"].Value = AppE.Application.ApplicationID;

            tran = cmd.Connection.BeginTransaction();
            try
            {
                cmd.Transaction = tran;
                cmd.CommandText = sqlString;
                AffectedRow = cmd.ExecuteNonQuery();
            }
            catch (SqlException es)
            {
                tran.Rollback();
                cn.Close();
                throw new ArgumentException(es.Message);
            }
            finally
            {
                tran.Commit();
                cn.Close();
            }
            return AffectedRow;
        }
    }
}