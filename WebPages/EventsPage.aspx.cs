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
    public partial class EventsPage : System.Web.UI.Page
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
                getallevents();

                if (Session["EmployeeId"] != null)
                {
                    getallevents();
                }

            }
        }

        private void getallevents()
        {
            List<EventDetails_Model> list = DAL.getallevents();
            if (list.Count > 0)
            {
                gvevent.DataSource = list;
                gvevent.DataBind();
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
            gvevent.DataSource = empty_list;
            row.Name = "Empty";
            gvevent.DataBind();
        }



        protected void btnSubmit_Click1(object sender, EventArgs e)
        {
            DateTime EventDate = Convert.ToDateTime(txtEventDate.Text);
            string EventMessage = txtEventMsg.Text;
            DateTime DispatchedDate = Convert.ToDateTime(txtDispatchDate.Text);
            DateTime CreatedDate = DateTime.Now;
            string Branch = ddlBranch.SelectedItem.Text;


            EventDetails_Model evnt = new EventDetails_Model();
            evnt.EventDate = EventDate;
            evnt.EventMessage = EventMessage;
            evnt.DispatchedDate = DispatchedDate;
            evnt.Branch = Branch;
            evnt.CreatedBy = Session["EmployeeId"].ToString();
            evnt.CreatedDate = CreatedDate;


            (string message, int status) = DAL.insertevent(evnt);
            if (status > 0)
            {
                lblSuccess.Text = message;
                txtDispatchDate.Text = "";
                txtEventDate.Text = "";
                txtEventMsg.Text = "";
                ddlBranch.ClearSelection();
                getallevents();
            }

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

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
        }

        protected void gvevent_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                Label eventdate = (Label)e.Row.FindControl("EventDate");
                Label Status = (Label)e.Row.FindControl("Status");

                if (eventdate != null && Status != null && !string.IsNullOrEmpty(eventdate.Text))
                {
                    DateTime eventDateValue = Convert.ToDateTime(eventdate.Text);

                    if (eventDateValue.Date < DateTime.Now.Date)
                    {
                        Status.Text = "Deactive";
                        Status.ForeColor = System.Drawing.Color.Red;
                    }
                    else
                    {
                        Status.Text = "Process";
                        Status.ForeColor = System.Drawing.Color.DarkGreen;
                    }
                }
            }

        }

        protected void txtEventDate_TextChanged(object sender, EventArgs e)
        {
            DateTime eventdate = Convert.ToDateTime(txtEventDate.Text);
            foreach (GridViewRow gvr in gvevent.Rows)
            {
                if (gvr.RowType == DataControlRowType.DataRow)
                {
                    Label EventDate = (Label)gvr.FindControl("EventDate");
                    if (EventDate != null && !string.IsNullOrEmpty(EventDate.Text))
                    {
                        DateTime eventDateValue = Convert.ToDateTime(EventDate.Text);
                        if (eventdate.Date == eventDateValue.Date)
                        {
                            lblError.Text = "An event is already scheduled on this date. Please choose a different date.";
                            txtEventDate.Text = "";
                            break;
                        }
                        else
                        {
                            lblError.Text = "";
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