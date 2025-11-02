using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.EnterpriseServices;
using System.Linq;
using System.Web;
using System.Web.Http.Filters;
using System.Web.UI;
using System.Web.UI.WebControls;
using UnionBank_UB_.DAL;
using UnionBank_UB_.Models;
using static System.Collections.Specialized.BitVector32;

namespace UnionBank_UB_.WebPages
{
    public partial class msgpage : System.Web.UI.Page
    {
        EmployeeDetails_DAL DAL = new EmployeeDetails_DAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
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
                getallemployees();
                ddlmessage.SelectedValue = "0";
                txtmsgs.Visible = false;
                btnsubmit.Visible = false;
                ddlDepartment.Visible = false;
                btnclose.Visible = false;
                lbldepartment.Visible = false;
                lblmessage.Visible = false;
                lblbranches.Visible = false;
                ddlbranches.Visible = false;
                lblfromnum.Visible = false;
                ddlfromnumber.Visible = false;
                getddldepartment();
                getddlbranches();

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
            ddlDepartment.DataSource = list;
            ddlDepartment.DataValueField = "Id";
            ddlDepartment.DataTextField = "DepartmentName";
            ddlDepartment.DataBind();
            ddlDepartment.Items.Insert(0, new ListItem("Select Department", "0"));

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


        protected void gvemployee_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Submit")
            {
                string Id = e.CommandArgument.ToString();
                Session["EmployeeId"] = Id;
                EmployeeDetails_Model emp = DAL.getdataById(Id);
                MsagRecords_Model msg = new MsagRecords_Model();
                msg.EmployeeId = emp.EmployeeId;
                msg.Password = emp.Password;
                msg.Name = emp.Name;
                msg.MobileNumber = emp.MobileNumber;
                msg.Designation = emp.Designation;
                msg.Gender = emp.Gender;
                msg.CreatedBy = Session["EmployeeId"].ToString();
                msg.Region = emp.Region;
                msg.Branch = emp.Branch;
                msg.FromNumber = ddlfromnumber.SelectedItem.Text;
                msg.CreatedDate = Convert.ToDateTime(DateTime.Now);
                GridViewRow row = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                TextBox txtmsg = (TextBox)row.FindControl("txtmsg");
                msg.Message = txtmsg.Text;
                (string message, int status) = DAL.storedatabyId(msg);
                if (status > 0)
                {
                    lblmsg.Text = message;
                    txtmsg.Text = "";
                }

            }


        }

        protected void gvemployee_RowEditing(object sender, GridViewEditEventArgs e)
        {


        }



        protected void select_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chkHeader = (CheckBox)sender;

            foreach (GridViewRow row in gvemployee.Rows)
            {
                if (row.RowType == DataControlRowType.DataRow)
                {
                    CheckBox chkRow = row.FindControl("chbox") as CheckBox;
                    CheckBox checkall = row.FindControl("select") as CheckBox;
                   
                    
                    if (chkRow != null)
                    {
                        chkRow.Checked = chkHeader.Checked;
                        ddlmessage.SelectedValue = "1";

                        txtmsgs.Visible = true;
                        btnsubmit.Visible = true;
                        ddlDepartment.Visible = true;
                        btnclose.Visible = true;
                        lbldepartment.Visible = true;
                        lblmessage.Visible = true;
                        lblbranches.Visible = true;
                        ddlbranches.Visible = true;
                        lblfromnum.Visible = true;
                        ddlfromnumber.Visible = true;
                    }
                    else if (chkRow.Checked == false)
                    {
                        chkRow.Checked = chkHeader.Checked;

                        ddlmessage.SelectedValue = "0";
                        txtmsgs.Visible = false;
                        btnsubmit.Visible = false;
                        ddlDepartment.Visible = false;
                        btnclose.Visible = false;
                        lbldepartment.Visible = false;
                        lblmessage.Visible = false;
                        lblbranches.Visible = false;
                        ddlbranches.Visible = false;
                        lblfromnum.Visible = false;
                        ddlfromnumber.Visible = false;
                    }

                }


            }
        
            if(chkHeader.Checked==false)
            {
                ddlmessage.SelectedValue = "0";
                ddlmessage_SelectedIndexChanged(sender,e);
            }
        }

        protected void ddlmessage_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlmessage.SelectedValue == "1")
            {
                
                foreach (GridViewRow row in gvemployee.Rows)
                {
                    if (row.RowType == DataControlRowType.DataRow)
                    {
                        CheckBox chkRow = row.FindControl("chbox") as CheckBox;
                        CheckBox checkAll = row.FindControl("select") as CheckBox;

                        if (chkRow != null)
                        {
                            chkRow.Checked = true; 
                        }
                    }
                }

               
                txtmsgs.Visible = true;
                btnsubmit.Visible = true;
                ddlDepartment.Visible = true;
                btnclose.Visible = true;
                lbldepartment.Visible = true;
                lblmessage.Visible = true;
                lblbranches.Visible = true;
                ddlbranches.Visible = true;
                lblfromnum.Visible = true;
                ddlfromnumber.Visible = true;
            }
            else if (ddlmessage.SelectedValue == "0")
            {
               
                txtmsgs.Visible = false;
                btnsubmit.Visible = false;
                ddlDepartment.Visible = false;
                btnclose.Visible = false;
                lbldepartment.Visible = false;
                lblmessage.Visible = false;
                lblbranches.Visible = false;
                ddlbranches.Visible = false;
                lblfromnum.Visible = false;
                ddlfromnumber.Visible = false;
            }
        }





        protected void btnclose_Click(object sender, EventArgs e)
        {
            


            foreach (GridViewRow row in gvemployee.Rows)
            {
                if (row.RowType == DataControlRowType.DataRow)
                {
                    CheckBox chkRow = row.FindControl("chbox") as CheckBox;
                    CheckBox checkAll = row.FindControl("select") as CheckBox;

                    if (chkRow != null)
                    {
                        chkRow.Checked = false;
                    }
                }



            
            }
            txtmsgs.Visible = false;
            btnsubmit.Visible = false;
            ddlDepartment.Visible = false;
            btnclose.Visible = false;
            lbldepartment.Visible = false;
            lblmessage.Visible = false;
            lblfromnum.Visible = false;
            ddlfromnumber.Visible = false;
            lblbranches.Visible = false;
            ddlbranches.Visible = false;
            ddlmessage.SelectedValue = "0";





        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            foreach (GridViewRow gvr in gvemployee.Rows)
            {
                if (gvr.RowType == DataControlRowType.DataRow)
                {
                    CheckBox chkitem = gvr.FindControl("chbox") as CheckBox;
                    Label lblempid = gvr.FindControl("EmployeeId") as Label;
                    TextBox txtmsg = gvr.FindControl("txtmsg") as TextBox;
                    if (chkitem.Checked)
                    {
                        if (txtmsg.Text == null)
                        {

                            string empid = lblempid.Text;
                            string msg = txtmsg.Text;
                            string Updateddate = DateTime.Now.ToString();
                            string CreatedBy= Session["EmployeeId"].ToString();
                            (string message, int status) = DAL.datasent(empid, msg, Updateddate,CreatedBy);

                        }
                        else if (txtmsg.Text != null)
                        {
                            string empid = lblempid.Text;
                            string msg = txtmsgs.Text;
                            string Updateddate = DateTime.Now.ToString();
                            string CreatedBy = Session["EmployeeId"].ToString();
                            (string message, int status) = DAL.datasent(empid, msg, Updateddate,CreatedBy);
                            if (status > 0)
                            {
                                lblmsg.Text = message;
                            }
                        }
                    }
                }
            }


        }   
            
            
        


    

        


        protected void ddlDepartment_SelectedIndexChanged(object sender, EventArgs e)
        {    
            DropDownList ddl = sender as DropDownList;
            if (ddl == null) return;

            string selectedValue = ddl.SelectedValue;

            foreach (GridViewRow gvRow in gvemployee.Rows)
            {
                if (gvRow.RowType == DataControlRowType.DataRow)
                {
                    
                    Label lblDesignation = gvRow.FindControl("Designation") as Label;
                    CheckBox chkRow = gvRow.FindControl("chbox") as CheckBox;

                    if (lblDesignation != null && chkRow != null)
                    {
                        if ((lblDesignation.Text == "Manager" && selectedValue == "1") ||
                            (lblDesignation.Text == "Clerk" && selectedValue == "2") ||
                            (lblDesignation.Text == "Cashier" && selectedValue == "3") ||
                            (lblDesignation.Text == "Security" && selectedValue == "4"))
                        {
                            chkRow.Checked = true;
                        }
                        else
                        {
                            chkRow.Checked = false;
                        }
                    }
                }
            }
        }

        protected void adminuser_Click(object sender, EventArgs e)
        {
            Response.Redirect("SignupPage.aspx");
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

        protected void ddlbranches_SelectedIndexChanged(object sender, EventArgs e)
        {

            {
                DropDownList ddl = sender as DropDownList;
                if (ddl == null) return;

                string selectedValue = ddl.SelectedItem.Text;

                foreach (GridViewRow gvRow in gvemployee.Rows)
                {
                    if (gvRow.RowType == DataControlRowType.DataRow)
                    {

                        Label lblbranch = gvRow.FindControl("Branch") as Label;
                        CheckBox chkRow = gvRow.FindControl("chbox") as CheckBox;

                        if (lblbranch != null && chkRow != null)
                        {
                            if ((lblbranch.Text == "Srikakulam" && selectedValue == "Srikakulam") ||
                                (lblbranch.Text == "Vizianagaram" && selectedValue == "Vizianagaram") ||
                                (lblbranch.Text == "Vizag" && selectedValue == "Vizag") ||
                                (lblbranch.Text == "Palasa" && selectedValue == "Palasa"))
                            {
                                chkRow.Checked = true;
                            }
                            else
                            {
                                chkRow.Checked = false;
                            }
                        }
                    }
                }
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
    

