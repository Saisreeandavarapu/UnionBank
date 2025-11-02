using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using UnionBank_UB_.Models;
using UnionBank_UB_.DAL;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace UnionBank_UB_.WebPages
{
    public partial class SignupPage : System.Web.UI.Page
    {
        EmployeeDetails_DAL DAL = new EmployeeDetails_DAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) 
            {
                getddlbranches();
                getddldepartment();
                //if (Session["EmpId"] != null)
                //{
                //    //fetchdata();
                   
                //    btngregister.Visible = false;
                //}
                //else
                //{
                  
                //    btngregister.Visible = true;
                //}
            }

        }
        private void getddlbranches()
        {
            List<BranchDetails_Models> list = DAL.getddlbranches();
            ddlbranch.DataSource = list;
            ddlbranch.DataValueField = "Id";
            ddlbranch.DataTextField = "BranchName";
            ddlbranch.DataBind();
            ddlbranch.Items.Insert(0, new ListItem("Select Branch", "0"));

        }
        private void getddldepartment()
        {
            List<DepartmentDetails_Models> list = DAL.getddldepartment();
            ddldesignation.DataSource = list;
            ddldesignation.DataValueField = "Id";
            ddldesignation.DataTextField = "DepartmentName";
            ddldesignation.DataBind();
            ddldesignation.Items.Insert(0, new ListItem("Select Department", "0"));

        }
        private string GenerateEmpId()
        {
            string empid = string.Empty;
            string strcon = ConfigurationManager.ConnectionStrings["Myconnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(strcon))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM EmployeeDetails", con);
                int count = (int)cmd.ExecuteScalar(); 

                if (count == 0)
                {
                    empid = "Emp101";
                }
                else
                {
                    empid = "Emp" + (101 + count).ToString(); 
                }
            }

            return empid;
        }



        protected void registerBtn_Click(object sender, EventArgs e)
        {
            string EmployeeId =GenerateEmpId();
            string name = txtname.Text;
            string Password = name + "@123";
            string mobileNumber=txtmobileno.Text;
            string Region = txtregion.Text;
            string Designation = ddldesignation.SelectedItem.Text;
            string branch=ddlbranch.SelectedItem.Text;
            string CreatedBy = EmployeeId;
            DateTime CreatedDate = DateTime.Now;
            string gender = string.Empty;

            if (rbfemale.Checked)
            {
                gender = "Female";
            }
            else if (rbmale.Checked)
            {
                gender = "Male";
            }
           else if (rbothers.Checked)
            {
                gender = "Others";
            }

            EmployeeDetails_Model emp = new EmployeeDetails_Model();
            emp.EmployeeId = EmployeeId;
            emp.Password = Password;
            emp.Name= name;
            emp.Region = Region;
            emp.MobileNumber= mobileNumber;
            emp.Designation = Designation;
            emp.Branch= branch;
            emp.CreatedBy= CreatedBy;
            emp.CreatedDate=CreatedDate;
            emp.Gender=gender;

            (string message, int status) = DAL.insertdata(emp);
            if(status >0)
            {
                lblmsg.Text= message;
                txtname.Text = "";
                txtregion.Text = "";
                txtmobileno.Text = "";
                ddldesignation.ClearSelection();
                ddlbranch.ClearSelection();
                rbfemale.Checked = false;
                rbmale.Checked = false;
                rbothers.Checked = false;

            }

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
        }
    }
}