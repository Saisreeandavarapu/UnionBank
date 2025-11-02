using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using UnionBank_UB_.Models;
using UnionBank_UB_.DAL;

namespace UnionBank_UB_.WebPages
{
    public partial class EmployeeDetailsReport : System.Web.UI.Page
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
                getallemployees();
                getddldepartment();
                getddlbranches();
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

        public void getallemployees()
        {
            List<EmployeeDetails_Model> list = DAL.getallemployees();
            if (list.Count > 0)
            {
                gvemployee.DataSource = list;
                gvemployee.DataBind();
            }
            else
            {
                inItGrid();
            }
        }

        private void inItGrid()
        {
            List<EmployeeDetails_Model> empty_list = new List<EmployeeDetails_Model>();
            EmployeeDetails_Model row = new EmployeeDetails_Model();
            gvemployee.DataSource = empty_list;
            row.Name = "Empty";
            gvemployee.DataBind();
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
        }

        protected void gvemployee_RowEditing(object sender, GridViewEditEventArgs e)
        {

        }

        protected void gvemployee_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

        }

        protected void gvemployee_RowCommand(object sender, GridViewCommandEventArgs e)
        {
        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            string EmployeeId = Session["EmployeeId"].ToString();
            string name = txtname.Text;
            string mobileNumber = txtmobileno.Text;
            string Designation = ddldesignation.SelectedItem.Text;
            string branch = ddlbranch.SelectedItem.Text;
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

            emp.Name = name;
            emp.MobileNumber = mobileNumber;
            emp.Designation = Designation;
            emp.Branch = branch;
            emp.Gender = gender;
            emp.CreatedBy = Session["EmployeeId"].ToString();

            (string message, int status) = DAL.UpdatedatabyId(emp);
            if (status > 0)
            {
                lblmsg.Text = message;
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

        

        protected void gvemployee_RowCommand2(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Edit")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "editModalScript", "var myModal = new bootstrap.Modal(document.getElementById('editModal')); myModal.show();", true);
                string Id = e.CommandArgument.ToString();
                Session["EmployeeId"] = Id;
                EmployeeDetails_Model emp = DAL.getdataById(Id);
                txtname.Text = emp.Name;
                txtmobileno.Text = emp.MobileNumber;
                txtregion.Text = emp.Region;
                ddlbranch.SelectedItem.Text = emp.Branch;
                ddldesignation.SelectedItem.Text = emp.Designation;

                string Gender = emp.Gender;
                if (Gender == "Female")
                {
                    rbfemale.Checked = true;
                }
                else if (Gender == "Male")
                {
                    rbfemale.Checked = true;
                }
                else if (Gender == "Others")
                {
                    rbfemale.Checked = true;
                }



            }
            else if (e.CommandName == "Delete")
            {
                string Id = e.CommandArgument.ToString();
                Session["EmployeeId"] = Id;
                (string message, int status) = DAL.deletedatabyId(Id);
                if (status > 0)
                {
                    lblmsg.Text = message;
                    getallemployees();
                }

            }
            else if (e.CommandName == "View")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "editModalScript", "var myModal = new bootstrap.Modal(document.getElementById('viewmodel')); myModal.show();", true);
                string Id = e.CommandArgument.ToString();
                Session["EmployeeId"] = Id;
                EmployeeDetails_Model emp = DAL.getdataById(Id);
                lblname.Text = emp.Name;
                lblname1.Text = emp.Name;
                lblmobileno.Text = emp.MobileNumber;
                lbldesignation.Text = emp.Designation;
                lblregion.Text = emp.Region;
                lblgender.Text = emp.Gender;
                lblbranch.Text = emp.Branch;
            }

        }

        protected void gvemployee_RowDeleting2(object sender, GridViewDeleteEventArgs e)
        {

        }

        protected void gvemployee_RowEditing2(object sender, GridViewEditEventArgs e)
        {

        }

        protected void btnprofile_Click(object sender, EventArgs e)
        {

            ScriptManager.RegisterStartupScript(this, this.GetType(), "editModalScript", "var myModal = new bootstrap.Modal(document.getElementById('adminModal')); myModal.show();", true);
            string EmployeeId = Session["EmployeeId"].ToString();
            EmployeeDetails_Model emp = DAL.getdataById(EmployeeId);
            alblname.Text = emp.Name;
            alblname1.Text = emp.Name;
            alblmobile.Text = emp.MobileNumber;
            albldesignation.Text = emp.Designation;
            alblregion.Text = emp.Region;
            alblgender.Text = emp.Gender;
            alblbranch.Text = emp.Branch;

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