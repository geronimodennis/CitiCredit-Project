using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;

using CitiCredit.wsGateway;

using BLL.entity;
using DAL.Security;

using DAL.common;

namespace DAL.Landlord
{
    public class ManagePropertyDAL
    {

        public Property_entity PropertyGet(int prpertyID )
        {
            string sqlString = "";
            DataAccessHelper da = new DataAccessHelper();
            SqlDataReader dr1,dr2;
            SqlConnection cn =  da.connectionDB;
            SqlCommand cmd = cn.CreateCommand();
            Property_entity prop = new Property_entity();

            Gateway ws = new Gateway();
            securityParameter sp = new securityParameter();

            sqlString = "select * from [sm_Property] where PropertyId = @PropertyID";

            cmd.Parameters.Add("@PropertyID", SqlDbType.Int);
            cmd.Parameters["@PropertyID"].Value = prpertyID;

            cmd.CommandText = sqlString;
            dr1=cmd.ExecuteReader();

            dr1.Read();
            //init smart move object
            ws = sp.setSecurityHeader();
            prop.PropertyID = prpertyID;

            if (dr1.HasRows)
            {
                  prop.smProperty = ws.PropertyGet((int)dr1["smPropertyID"]);
               
            }
            else
            {
                prop.smProperty = ws.PropertyGet(-1);
            }
            dr1.Close();

            sqlString = "select * from [Property] where PropertyId = @PropertyID";
            cmd.CommandText = sqlString;
            dr2 = cmd.ExecuteReader();
            dr2.Read();
            prop.smProperty.Name = (string)dr2["PropertyName"];
            prop.smProperty.Phone = (string)dr2["PhoneNo"];
            prop.smProperty.PhoneExtension = (string)dr2["Ext"];
            prop.smProperty.Street = (string)dr2["StreetAddress"];
            prop.smProperty.City = (string)dr2["City"];
            prop.smProperty.State = StateIden.getVal ((string)dr2["State"]);
            prop.smProperty.Zip = (string)dr2["ZipCode"];
            prop.smProperty.Active = (Boolean)dr2["isActive"];
            prop.smProperty.Classification = Classifications.Conventional;


            foreach (Question q in prop.smProperty.Questions)
            {
                q.SelectedAnswer = "B";
            }
            
            /*
            prop.smProperty.Name = (string)dr["PropertyName"];
            prop.smProperty.Name = (string)dr["PropertyName"];
            prop.smProperty.Name = (string)dr["PropertyName"];
            prop.smProperty.Name = (string)dr["PropertyName"];
            prop.smProperty.Name = (string)dr["PropertyName"];
            prop.smProperty.Name = (string)dr["PropertyName"];*/
            cn.Close();
            return prop ;
        }

        public int PropertySave( Property_entity prop)
        {
            int AffectedRow = 0;
            string sqlString = "";

            //database connectivity variable
            SqlDataReader dr;
            SqlTransaction trans;
            DataAccessHelper da = new DataAccessHelper();
            SqlConnection cn =  da.connectionDB;
            SqlCommand cmd = cn.CreateCommand();

            //web service variable
            Gateway ws = new Gateway();
            securityParameter sp = new securityParameter();

            //init Smartmove WSDL
            ws = sp.setSecurityHeader();
            prop.smProperty = ws.PropertySave(prop.smProperty);

            sqlString = "select * from [sm_Property] where smPropertyId = @smPropertyID";
            //add parameters
            cmd.Parameters.Add("@PropertyID", SqlDbType.Int);
            cmd.Parameters.Add("@smPropertyID", SqlDbType.Int);
            //init parameters
            cmd.Parameters["@PropertyID"].Value = prop.PropertyID;                 //our PropertyID
            cmd.Parameters["@smPropertyID"].Value = prop.smProperty.PropertyID;    //smartmove PropertyID

            cmd.CommandText = sqlString;
            dr=cmd.ExecuteReader();

            //if dr.HasRows == true update else edit
            switch (dr.HasRows)
            {
                case true:
                    sqlString = "Update sm_property set smPropertyID=@smPropertyID where smPropertyID=@smPropertyID";
                    break; 
                case false:
                    sqlString = "insert into sm_property (PropertyID,smPropertyID)values(@PropertyID,@smPropertyID)";
                    break;
            }
            dr.Close();
            if (!sqlString.Equals(""))
            {
                trans = cn.BeginTransaction();
                try
                {
                    cmd.Transaction = trans;
                    cmd.CommandText = sqlString;
                    AffectedRow = cmd.ExecuteNonQuery();
                }
                catch (SqlException e)
                {
                    trans.Rollback();
                    cn.Close();
                    throw new ArgumentException(e.Message);
                }
                finally
                {
                    trans.Commit();
                    cn.Close();
                }
            }

            cmd.Clone();
            cn.Close();
            return AffectedRow;
        }

        public IList<PropertyQuestion> getPropertyQuestion(int propertyID)
        {
            CitiCredit.wsGateway.Gateway ws = new Gateway();
            List<PropertyQuestion> lst = new List<PropertyQuestion>();
            securityParameter sp = new securityParameter();

            ws = sp.setSecurityHeader();

            Property prop;
            prop = ws.PropertyGet(-1);

            foreach (Question q in prop.Questions)
            {
                PropertyQuestion pq = new PropertyQuestion();
               
                pq.QuestionText = (string)q.QuestionText.Split('?')[0] +"?" ;
                int cnt=0;
                DAL.common.DataAccessHelper da = new DAL.common.DataAccessHelper();

                foreach (Answer ans in q.Options)
                {
                    PropertyQuestionAnswerOption pqao = new PropertyQuestionAnswerOption();
                    pqao.AnswerDescription = ans.AnswerDescription;
                    pqao.AnswerText = ans.AnswerText;
                    pq.AnswerOptions.Add(pqao);
                }

                lst.Add(pq);
            }
            
            return lst;
        }
    }
    public  class StateIden 
    {
        public static States getVal(string statevalue)
        {
            States st = new States();
            st = States.__;
            if (!Enum.TryParse<States>(statevalue, out st))
            {
                st = States.__;
            }
            return st;
        }
    }
}