using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using UnionBank_UB_.DAL;
using UnionBank_UB_.Models;

namespace UnionBank_UB_.WebPages
{
    public partial class Reports : System.Web.UI.Page
    {
        EmployeeDetails_DAL DAL = new EmployeeDetails_DAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"].ToString() == "Admin")
            {
                btnprofile.Visible = true;
                btnempprofile.Visible = false;
            }
            else if (Session["Role"].ToString() == "Employee")
            {
                btnempprofile.Visible = true;
                btnprofile.Visible = false;
            }
            if (!IsPostBack)
            {
                getddlbranches();
                getddldepartment();

                
            }

        }
        private void getddlbranches()
        {
            List<BranchDetails_Models> list = DAL.getddlbranches();
            ddlbranches.DataSource = list;
            ddlbranches.DataValueField = "Id";
            ddlbranches.DataTextField = "BranchName";
            ddlbranches.DataBind();
            ddlbranches.Items.Insert(0, new ListItem("Select Branch", "0"));

        }
        private void getddldepartment()
        {
            List<DepartmentDetails_Models> list = DAL.getddldepartment();
            ddldepartment.DataSource = list;
            ddldepartment.DataValueField = "Id";
            ddldepartment.DataTextField = "DepartmentName";
                ddldepartment.DataBind();
            ddldepartment.Items.Insert(0, new ListItem("Select Department", "0"));

        }
        private void loadEmployees()
        {
            string search = txtSearch.Text.Trim();  
            List<EmployeeDetails_Model> list = DAL.getEmployeeById(search);
            gvemployee.DataSource = list;
            gvemployee.DataBind();
        }


        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
        }

        protected void ddldepartment_SelectedIndexChanged(object sender, EventArgs e)
        {
            string Designation = ddldepartment.SelectedItem.ToString();
            List<EmployeeDetails_Model> list = DAL.getDepartmentById(Designation);
            if (list.Count > 0)
            {
                gvemployee.DataSource = list;
                gvemployee.DataBind();
            }
           
        }

        

       
     

        protected void ddlbranches_SelectedIndexChanged(object sender, EventArgs e)
        {
            string branch = ddlbranches.SelectedItem.ToString();
            List<EmployeeDetails_Model> list = DAL.getBranchesById(branch);
            if (list.Count > 0)
            {
                gvemployee.DataSource = list;
                gvemployee.DataBind();
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {

            loadEmployees();
        }

        protected void btnprofile_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "editModalScript", "var myModal = new bootstrap.Modal(document.getElementById('adminModal')); myModal.show();", true);
            string EmployeeId = Session["EmployeeId"].ToString();
            EmployeeDetails_Model emp = DAL.getdataById(EmployeeId);
            lblname.Text = emp.Name;
            lblname1.Text = emp.Name;
            lblmobileno.Text = emp.MobileNumber;
            lbldesignation.Text = emp.Designation;
            lblregion.Text = emp.Region;
            lblgender.Text = emp.Gender;
            lblbranch.Text = emp.Branch;
        }

        protected void btnLogout_Click1(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
        }

        protected void btnempprofile_Click(object sender, EventArgs e)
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