using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using UnionBank_UB_.DAL;
using UnionBank_UB_.Models;

namespace UnionBank_UB_.WebPages
{
    public partial class AddminPage : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["Myconnection"].ConnectionString;
        EmployeeDetails_DAL DAL=new EmployeeDetails_DAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                if (Session["Role"].ToString() == "Admin")
                {
                    btnadminprofile.Visible = true;
                    btnempprofile.Visible = false;
                }
                else if (Session["Role"].ToString() == "Employee")
                {
                    btnempprofile.Visible = true;
                    btnadminprofile.Visible = false;
                }

                int totalEmployees = EmpCount();
                lblcount.Text = totalEmployees.ToString();
                int totalbranches = branchCount();
                countbranch.Text = totalbranches.ToString();
                getddlbranches();
                int totaldept = DepartmentCount();
                countdept.Text = totaldept.ToString();


                if (Session["EmployeeId"] !=null)
                {
                    string EmployeeId = Session["EmployeeId"].ToString();
                    EmployeeDetails_Model emp = DAL.getdataById(EmployeeId);
                    lbladminname.Text = emp.Name;
                   
                    

                }
            }
        }

        private int DepartmentCount()
        {
            int count = 0;
            string query = "SELECT COUNT(*) FROM DepartmentDetails";

            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                count = (int)cmd.ExecuteScalar();
                conn.Close();
            }

            return count;

        }

        private int branchCount()
        {
            int count = 0;
            string query = "SELECT COUNT(*) FROM BranchDetails";

            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                count = (int)cmd.ExecuteScalar();
                conn.Close();
            }

            return count;
        }

      
        private void getddlbranches()
        {
            List<BranchDetails_Models> list = DAL.getddlbranches();
            ddlBranch.DataSource = list;
            ddlBranch.DataValueField = "Id";
            ddlBranch.DataTextField = "BranchName";
            ddlBranch.DataBind();
            ddlBranch.Items.Insert(0, new ListItem("Select Branch", "0"));

        }

        protected void adminuser_Click(object sender, EventArgs e)
        {
            Response.Redirect("SignupPage.aspx");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
        }

        protected void btnProfile_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "editModalScript", "var myModal = new bootstrap.Modal(document.getElementById('editModal')); myModal.show();", true);
            //string Id = e.CommandArgument.ToString();
            //Session["EmployeeId"] = Id;
            //EmployeeDetails_Model emp = DAL.getdataById(Id);
            //txtname.Text = emp.Name;
            //txtmobileno.Text = emp.MobileNumber;
            //txtregion.Text = emp.Region;
            //ddlbranch.SelectedItem.Text = emp.Branch;
            //ddldesignation.SelectedItem.Text = emp.Designation;
            //string Gender = emp.Gender;
            //if (Gender == "Female")
            //{
            //    rbfemale.Checked = true;
            //}
            //else if (Gender == "Male")
            //{
            //    rbfemale.Checked = true;
            //}
            //else if (Gender == "Others")
            //{
            //    rbfemale.Checked = true;
            //}
        }

        

        protected void btnprofile_Click2(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "editModalScript", "var myModal = new bootstrap.Modal(document.getElementById('adminModal')); myModal.show();", true);
           
            string EmployeeId = Session["EmployeeId"].ToString();
            EmployeeDetails_Model emp =DAL.getdataById(EmployeeId);
            lblname.Text = emp.Name;
            lblname1.Text = emp.Name;
            lblmobileno.Text = emp.MobileNumber;
            lbldesignation.Text = emp.Designation;
            lblregion.Text = emp.Region;
            lblgender.Text= emp.Gender;
            lblbranch.Text = emp.Branch;    


        }
        public int EmpCount()
        {
            int count = 0;
            string query = "SELECT COUNT(*) FROM EmployeeDetails";

            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                count = (int)cmd.ExecuteScalar();  
                conn.Close();
            }

            return count;
        }

        protected void btnAddBranch_Click(object sender, EventArgs e)
        {
            string BranchName = txtBranchName.Text;
            string BranchLocation = txtBranchLocation.Text;
            string CreatedBy = Session["EmployeeId"].ToString();
            DateTime IssueDate = DateTime.Now;

            BranchDetails_Models branch=new BranchDetails_Models();
            branch.BranchName = BranchName;
            branch.BranchLocation = BranchLocation;
            branch.IssueDate = IssueDate;
            branch.CreatedBy = CreatedBy;

            (string Message, int status) = DAL.insertBranch(branch);
          
        }

        protected void btnAddDept_Click(object sender, EventArgs e)
        {
            string DepartmentName = txtDeptName.Text;
            string DepartmentLocation = txtBranchLocation.Text;
            string CreatedBy = Session["EmployeeId"].ToString();
            DateTime IssueDate = DateTime.Now;

            DepartmentDetails_Models dept = new DepartmentDetails_Models();
            dept.DepartmentName = DepartmentName;
            dept.DepartmentLocation = DepartmentLocation;
            dept.IssueDate = IssueDate;
            dept.CreatedBy = CreatedBy;

            (string Message, int status) = DAL.insertDepartment(dept);
            if (status > 0)
            {
                txtDeptName.Text = "";
                ddlBranch.ClearSelection();
            }

        }

        

        protected void btnempprofile_Click1(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "editModalScript", "var myModal = new bootstrap.Modal(document.getElementById('employeeModal')); myModal.show();", true);

            string EmployeeId = Session["EmployeeId"].ToString();
            EmployeeDetails_Model emp = DAL.getdataById(EmployeeId);
            lblempname.Text = emp.Name;
            emplblname.Text = emp.Name;
            emplblmobile.Text = emp.MobileNumber;
            lblempdesignation.Text = emp.Designation;
            emplblregion.Text = emp.Region;
            emplblgender.Text = emp.Gender;
            emplblbranch.Text = emp.Branch;
        }
    }
}