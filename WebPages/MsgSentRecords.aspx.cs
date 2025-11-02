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
    public partial class MsgSentRecords : System.Web.UI.Page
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
                getallmsgdata();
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
        private void getallmsgdata()
        {
            List<MsagRecords_Model> msg = DAL.getmsgrecords();
            if (msg.Count > 0)
            {
                gvmsgdata.DataSource = msg;
                gvmsgdata.DataBind();
            }
            else
            {
                inItGrid();
            }
        }

        private void loadEmployees()
        {
            string search = txtSearch.Text.Trim();
            List<MsagRecords_Model> list = DAL.getEmployeeMsgById(search);
            gvmsgdata.DataSource = list;
            gvmsgdata.DataBind();
        }
        private void inItGrid()
        {
            List<MsagRecords_Model> empty_list = new List<MsagRecords_Model>();
            MsagRecords_Model row = new MsagRecords_Model();
            gvmsgdata.DataSource = empty_list;
            row.Name = "Empty Grid";
            gvmsgdata.DataBind();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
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

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            loadEmployees();
        }

        protected void ddldepartment_SelectedIndexChanged(object sender, EventArgs e)
        {
            string Designation = ddldepartment.SelectedItem.ToString();
            List<MsagRecords_Model> list = DAL.getDepartmentmsgById(Designation);
            if (list.Count > 0)
            {
                gvmsgdata.DataSource = list;
                gvmsgdata.DataBind();
            }

        }

        protected void ddlbranches_SelectedIndexChanged(object sender, EventArgs e)
        {
            string branch = ddlbranches.SelectedItem.ToString();
            List<MsagRecords_Model> list = DAL.getBranchesmsgById(branch);
            if (list.Count > 0)
            {
                gvmsgdata.DataSource = list;
                gvmsgdata.DataBind();
            }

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