using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Text;


using System.Data.SqlClient;
using System.Configuration;

using System.IO;

namespace DAL.common
{

    public class DataAccessHelper
    {
        private SqlConnection _connectionDB = new SqlConnection();
        private SqlTransaction _transsactionDB;
        private SqlDataReader _dataReaderDB;
       
        public SqlConnection  connectionDB{
           
           get{
                _connectionDB.ConnectionString = ConfigurationManager.ConnectionStrings["mainconnection"].ToString();
                _connectionDB.Open();
                return _connectionDB;
            }
        }
        
        public SqlTransaction transactionDB {
           get
           {
                return _transsactionDB;
            }
        }
        public void createTransaction(){
            _transsactionDB = connectionDB.BeginTransaction();
        }

        public SqlDataReader dataReaderDB( string sqlString ,SqlParameterCollection sqlParams)
        {
            SqlCommand cmd = connectionDB.CreateCommand();
            cmd.Parameters.Add(sqlParams);
            cmd.CommandText = sqlString;
            return cmd.ExecuteReader();
        }

        public void createFile(object value)
        {
            /*
            StreamWriter fp;
            fp = File.CreateText("d:/txt.txt");
            fp.WriteLine(value);
            fp.Close();
             */

        }

    }

}