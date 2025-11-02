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
    public partial class LoginPage : System.Web.UI.Page
    {
        EmployeeDetails_DAL DAl=new EmployeeDetails_DAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                
                //if (Session["EmployeeId"] != null)
                //{
                //    Session["EmployeeId"] = txtusername.Text;
                //}
                //else
                //{
                //    Response.Redirect("LoginPage.aspx");
                //}
            }
        }

        protected void submit_Click(object sender, EventArgs e)
        {
            string UserId = txtusername.Text;
            string Password = txtpassword.Text;

            EmployeeDetails_Model emp = DAl.logindata(UserId,Password);
            if (emp.EmployeeId == UserId && emp.Password == Password)
            {
                Session["EmployeeId"] = txtusername.Text;
                Session["Role"] = emp.Role;
                Response.Redirect("AddminPage.aspx");
            }
            else
            {
                lblmsg.Text = "Invalid UserId and Password";
            }

            
            
        }

       

        protected void btnforgotpassword_Click(object sender, EventArgs e)
        {
            Response.Redirect("ForgotPasswordPage.aspx");
        }
    }
}