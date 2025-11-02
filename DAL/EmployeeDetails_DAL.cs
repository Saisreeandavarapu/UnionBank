using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using UnionBank_UB_.DAL;
using UnionBank_UB_.Models;

namespace UnionBank_UB_.DAL
{
    public class EmployeeDetails_DAL
    {
        string strcon = ConfigurationManager.ConnectionStrings["Myconnection"].ConnectionString;
        public List<EmployeeDetails_Model> getallemployees()
        {
            List<EmployeeDetails_Model> list = new List<EmployeeDetails_Model>();

            string query = $@"select * from EmployeeDetails";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        EmployeeDetails_Model emp = new EmployeeDetails_Model();
                        emp.EmployeeId = dt.Rows[i]["EmployeeId"].ToString();
                        emp.Password = dt.Rows[i]["EmployeePassword"].ToString();
                        emp.Name = dt.Rows[i]["Name"].ToString();
                        emp.MobileNumber = dt.Rows[i]["MobileNumber"].ToString();
                        emp.Designation = dt.Rows[i]["Designation"].ToString();
                        emp.Region = dt.Rows[i]["Region"].ToString();
                        emp.Gender = dt.Rows[i]["Gender"].ToString();
                        emp.Branch = dt.Rows[i]["Branch"].ToString();
                        emp.CreatedDate = Convert.ToDateTime(dt.Rows[i]["CreatedDate"]);
                        emp.CreatedBy = dt.Rows[i]["CreatedBy"].ToString();
                        list.Add(emp);
                    }
                }
                conn.Close();
            }
            return list;
        }
        public EmployeeDetails_Model getdataById(string Id)
        {
            string query = "SELECT * FROM EmployeeDetails WHERE EmployeeId = @EmployeeId";
            EmployeeDetails_Model emp = new EmployeeDetails_Model();

            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@EmployeeId", Id);

                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    emp.EmployeeId = dt.Rows[0]["EmployeeId"].ToString();
                    emp.Password = dt.Rows[0]["EmployeePassword"].ToString();
                    emp.Name = dt.Rows[0]["Name"].ToString();
                    emp.MobileNumber = dt.Rows[0]["MobileNumber"].ToString();
                    emp.Designation = dt.Rows[0]["Designation"].ToString();
                    emp.Region = dt.Rows[0]["Region"].ToString();
                    emp.Gender = dt.Rows[0]["Gender"].ToString();
                    emp.Branch = dt.Rows[0]["Branch"].ToString();
                    emp.CreatedBy = dt.Rows[0]["CreatedBy"].ToString();
                }

                conn.Close();
            }
            return emp;
        }

        public (string, int) storedatabyId(MsagRecords_Model msg)
        {
            string message = string.Empty;
            int Status = 0;

            try
            {
                string query = @"INSERT INTO MsgDetails
            ([EmployeeId], [EmployeePassword], [Name], [MobileNumber], [Designation], [Region], [Gender], [Branch], [CreatedDate], [CreatedBy], [Message])
            VALUES (@EmployeeId, @EmployeePassword, @Name, @MobileNumber, @Designation, @Region, @Gender, @Branch, @CreatedDate, @CreatedBy, @Message)";

                using (SqlConnection conn = new SqlConnection(strcon))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(query, conn);

                    cmd.Parameters.AddWithValue("@EmployeeId", msg.EmployeeId);
                    cmd.Parameters.AddWithValue("@EmployeePassword", msg.Password);
                    cmd.Parameters.AddWithValue("@Name", msg.Name);
                    cmd.Parameters.AddWithValue("@MobileNumber", msg.MobileNumber);
                    cmd.Parameters.AddWithValue("@Designation", msg.Designation);
                    cmd.Parameters.AddWithValue("@Region", msg.Region);
                    cmd.Parameters.AddWithValue("@Gender", msg.Gender);
                    cmd.Parameters.AddWithValue("@Branch", msg.Branch);
                    cmd.Parameters.AddWithValue("@CreatedDate", msg.CreatedDate);
                    cmd.Parameters.AddWithValue("@CreatedBy", msg.CreatedBy);
                    cmd.Parameters.AddWithValue("@Message", msg.Message);

                    Status = cmd.ExecuteNonQuery();

                    if (Status > 0)
                    {
                        message = "Message will be sent successfully.";
                    }

                    conn.Close();
                }
            }
            catch (Exception e)
            {
                message = e.Message;
            }

            return (message, Status);
        }

        public List<MsagRecords_Model> getmsgrecords()
        {
            List<MsagRecords_Model> list = new List<MsagRecords_Model>();

            string query = $@"select * from MsgDetails";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        MsagRecords_Model emp = new MsagRecords_Model();
                        emp.EmployeeId = dt.Rows[i]["EmployeeId"].ToString();
                        emp.Password = dt.Rows[i]["EmployeePassword"].ToString();
                        emp.Name = dt.Rows[i]["Name"].ToString();
                        emp.MobileNumber = dt.Rows[i]["MobileNumber"].ToString();
                        emp.Designation = dt.Rows[i]["Designation"].ToString();
                        emp.Region = dt.Rows[i]["Region"].ToString();
                        emp.Gender = dt.Rows[i]["Gender"].ToString();
                        emp.Branch = dt.Rows[i]["Branch"].ToString();
                        emp.CreatedDate = Convert.ToDateTime(dt.Rows[i]["CreatedDate"]);
                        emp.CreatedBy = dt.Rows[i]["CreatedBy"].ToString();
                        emp.Message = dt.Rows[i]["Message"].ToString();
                        list.Add(emp);
                    }
                }
                conn.Close();
            }
            return list;
        }
        public (string, int) datasent(string EmpId, string Msg, string Updatedate,string CreatedBy)
        {
            string Message = string.Empty;
            int status = 0;
            MsagRecords_Model emp = new MsagRecords_Model();


            string query = "SELECT * FROM EmployeeDetails WHERE EmployeeId = @EmployeeId";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@EmployeeId", EmpId);

                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    emp.EmployeeId = dt.Rows[0]["EmployeeId"].ToString();
                    emp.Password = dt.Rows[0]["EmployeePassword"].ToString();
                    emp.Name = dt.Rows[0]["Name"].ToString();
                    emp.Designation = dt.Rows[0]["Designation"].ToString();
                    emp.MobileNumber = dt.Rows[0]["MobileNumber"].ToString();
                    emp.Region = dt.Rows[0]["Region"].ToString();
                    emp.Gender = dt.Rows[0]["Gender"].ToString();
                    emp.Branch = dt.Rows[0]["Branch"].ToString();
                    


                }
            }


            try
            {
                string query2 = @"INSERT INTO MsgDetails
            ([EmployeeId], [EmployeePassword], [Name], [MobileNumber], [Designation], [Region], [Gender], [Branch], [CreatedDate], [CreatedBy],[Message])
            VALUES (@EmployeeId, @EmployeePassword, @Name, @MobileNumber, @Designation, @Region, @Gender, @Branch, @CreatedDate, @CreatedBy,@Message)";


                using (SqlConnection connn = new SqlConnection(strcon))
                {
                    connn.Open();
                    SqlCommand cd = new SqlCommand(query2, connn);
                    cd.Parameters.AddWithValue("@EmployeeId", emp.EmployeeId);
                    cd.Parameters.AddWithValue("@EmployeePassword", emp.Password);
                    cd.Parameters.AddWithValue("@Name", emp.Name);
                    cd.Parameters.AddWithValue("MobileNumber", emp.MobileNumber);
                    cd.Parameters.AddWithValue("@Designation", emp.Designation);
                    cd.Parameters.AddWithValue("@Region", emp.Region);
                    cd.Parameters.AddWithValue("@Gender", emp.Gender);
                    cd.Parameters.AddWithValue("@Branch", emp.Branch);
                    cd.Parameters.AddWithValue("@CreatedBy", CreatedBy);


                    if (DateTime.TryParse(Updatedate, out DateTime parsedDate))
                    {
                        cd.Parameters.AddWithValue("@CreatedDate", parsedDate);
                    }
                    else
                    {
                        cd.Parameters.AddWithValue("@CreatedDate", DateTime.Now); // fallback
                    }

                    cd.Parameters.AddWithValue("@Message", Msg);

                    int k = cd.ExecuteNonQuery();
                    if (k > 0)
                    {
                        status = k;
                        Message = "Message Sent Successfully To All";
                    }
                }
            }
            catch (Exception e)
            {
                Message = e.Message;
            }

            return (Message, status);
        }
        public (string, int) insertdata(EmployeeDetails_Model emp)
        {
            string message = string.Empty;
            int status = 0;

            try
            {
                string query = @"INSERT INTO EmployeeDetails
            ([EmployeeId], [EmployeePassword], [Name], [MobileNumber], [Designation], [Region], [Gender], [Branch], [CreatedDate], [CreatedBy])
            VALUES (@EmployeeId, @EmployeePassword, @Name, @MobileNumber, @Designation, @Region, @Gender, @Branch, @CreatedDate, @CreatedBy)";

                using (SqlConnection conn = new SqlConnection(strcon))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@EmployeeId", emp.EmployeeId);
                        cmd.Parameters.AddWithValue("@EmployeePassword", emp.Password);
                        cmd.Parameters.AddWithValue("@Name", emp.Name);
                        cmd.Parameters.AddWithValue("@MobileNumber", emp.MobileNumber);
                        cmd.Parameters.AddWithValue("@Designation", emp.Designation);
                        cmd.Parameters.AddWithValue("@Region", emp.Region);
                        cmd.Parameters.AddWithValue("@Gender", emp.Gender);
                        cmd.Parameters.AddWithValue("@Branch", emp.Branch);
                        cmd.Parameters.AddWithValue("@CreatedDate", emp.CreatedDate);
                        cmd.Parameters.AddWithValue("@CreatedBy", emp.CreatedBy);

                        int k = cmd.ExecuteNonQuery();
                        if (k > 0)
                        {
                            status = k;
                            message = "Employee Details Inserted Successfully";
                        }
                    }
                }
            }
            catch (Exception e)
            {
                message = e.Message;
            }

            return (message, status);
        }

        public (string, int) deletedatabyId(string Id)
        {
            string message = string.Empty;
            int status = 0;
            try
            {
                string query = $@"delete from EmployeeDetails where EmployeeId='{Id}'";

                using (SqlConnection conn = new SqlConnection(strcon))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(query, conn);
                    int k = cmd.ExecuteNonQuery();
                    if (k > 0)
                    {
                        status = k;
                        message = "Employee Details Deleted Sucessfully";
                    }
                    conn.Close();
                }
            }
            catch (Exception e)
            {
                message = e.Message;
            }
            return (message, status);

        }
        public (string, int) UpdatedatabyId(EmployeeDetails_Model emp)
        {
            string message = string.Empty;
            int status = 0;
            try
            {
                string query = $@"update EmployeeDetails set [Name]='{emp.Name}',[MobileNumber]={emp.MobileNumber},[Designation]='{emp.Designation}',[Region]='{emp.Region}',[Gender]='{emp.Gender}',[Branch]='{emp.Branch}',[CreatedBy]='{emp.CreatedBy}'
                where EmployeeId='{emp.EmployeeId}'";

                using (SqlConnection conn = new SqlConnection(strcon))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(query, conn);
                    int k = cmd.ExecuteNonQuery();
                    if (k > 0)
                    {
                        status = k;
                        message = "Employee Details Updated Sucessfully";
                    }
                    conn.Close();
                }
            }
            catch (Exception e)
            {
                message = e.Message;
            }
            return (message, status);
        }
        public List<EmployeeDetails_Model> getDepartmentById(string Designation)
        {
            List<EmployeeDetails_Model> list = new List<EmployeeDetails_Model>();


            string query = $@"select * from EmployeeDetails where Designation='{Designation}'";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        EmployeeDetails_Model emp = new EmployeeDetails_Model();
                        emp.Id = Convert.ToInt32(dt.Rows[i]["Id"]);
                        emp.EmployeeId = dt.Rows[i]["EmployeeId"].ToString();
                        emp.Password = dt.Rows[i]["EmployeePassword"].ToString();
                        emp.Name = dt.Rows[i]["Name"].ToString();
                        emp.MobileNumber = dt.Rows[i]["MobileNumber"].ToString();
                        emp.Designation = dt.Rows[i]["Designation"].ToString();
                        emp.Region = dt.Rows[i]["Region"].ToString();
                        emp.Gender = dt.Rows[i]["Gender"].ToString();
                        emp.Branch = dt.Rows[i]["Branch"].ToString();

                        list.Add(emp);
                    }
                }
                conn.Close();
            }
            return list;

        }
        public List<EmployeeDetails_Model> getBranchesById(string Branch)
        {
            List<EmployeeDetails_Model> list = new List<EmployeeDetails_Model>();


            string query = $@"select * from EmployeeDetails where Branch='{Branch}'";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        EmployeeDetails_Model emp = new EmployeeDetails_Model();
                        emp.Id = Convert.ToInt32(dt.Rows[i]["Id"]);
                        emp.Password = dt.Rows[i]["EmployeePassword"].ToString();
                        emp.Name = dt.Rows[i]["Name"].ToString();
                        emp.MobileNumber = dt.Rows[i]["MobileNumber"].ToString();
                        emp.Designation = dt.Rows[i]["Designation"].ToString();
                        emp.Region = dt.Rows[i]["Region"].ToString();
                        emp.Gender = dt.Rows[i]["Gender"].ToString();
                        emp.Branch = dt.Rows[i]["Branch"].ToString();


                        list.Add(emp);
                    }
                }
                conn.Close();
            }
            return list;

        }
        public EmployeeDetails_Model logindata(string UserId, string Password)
        {
            string query = $@"select * from EmployeeDetails where EmployeeId='{UserId}' and EmployeePassword='{Password}'";
            EmployeeDetails_Model emp = new EmployeeDetails_Model();
            using (SqlConnection con = new SqlConnection(strcon))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(query, con);
                DataTable dt = new DataTable();
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    emp.EmployeeId = dt.Rows[0]["EmployeeId"].ToString();
                    emp.Password = dt.Rows[0]["EmployeePassword"].ToString();
                    emp.Role = dt.Rows[0]["Role"].ToString();
                }
                con.Close();
            }
            return emp;
        }
        public (string, int) insertevent(EventDetails_Model evnt)
        {
            string message = string.Empty;
            int status = 0;

            string query = @"INSERT INTO EventDetails
                 ([EventDate], [EventMessage], [DispatchedDate], [Branch],[CreatedBy], [CreatedDate])
                 VALUES (@EventDate, @EventMessage, @DispatchedDate, @Branch,@CreatedBy, @CreatedDate)";

            using (SqlConnection con = new SqlConnection(strcon))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {

                    cmd.Parameters.AddWithValue("@EventDate", evnt.EventDate);
                    cmd.Parameters.AddWithValue("@EventMessage", evnt.EventMessage);
                    cmd.Parameters.AddWithValue("@DispatchedDate", evnt.DispatchedDate);
                    cmd.Parameters.AddWithValue("@Branch", evnt.Branch);
                    cmd.Parameters.AddWithValue("@CreatedBy", evnt.CreatedBy);
                    cmd.Parameters.AddWithValue("@CreatedDate", evnt.CreatedDate);

                    con.Open();
                    int k = cmd.ExecuteNonQuery();

                    if (k > 0)
                    {
                        status = k;
                        message = "✅ Event details inserted successfully!";
                    }
                    else
                    {
                        message = "⚠️ Failed to insert event details.";
                    }
                }
            }

            return (message, status);

        }
        public List<EventDetails_Model> getallevents()
        {
            List<EventDetails_Model> list = new List<EventDetails_Model>();

            string query = $@"select * from EventDetails";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        EventDetails_Model evnt = new EventDetails_Model();
                        evnt.Id = Convert.ToInt32(dt.Rows[i]["Id"]);
                        evnt.EventDate = Convert.ToDateTime(dt.Rows[i]["EventDate"]);
                        evnt.EventMessage = dt.Rows[i]["EventMessage"].ToString();
                        evnt.DispatchedDate = Convert.ToDateTime(dt.Rows[i]["DispatchedDate"]);
                        evnt.Branch = dt.Rows[i]["Branch"].ToString();

                        list.Add(evnt);
                    }

                }
                conn.Close();
            }
            return list;
        }
        public List<EmployeeDetails_Model> getEmployeeById(string search)
        {
            string query = @"
        SELECT 
            Id,
            EmployeeId,
            EmployeePassword,
            Name,
            MobileNumber,
            Designation,
            Region,
            Gender,
            Branch,
            CreatedDate,
            CreatedBy
        FROM EmployeeDetails
        WHERE 
            EmployeeId LIKE '%' + @search + '%' OR
            Name LIKE '%' + @search + '%' OR
            MobileNumber LIKE '%' + @search + '%' OR
            Designation LIKE '%' + @search + '%' OR
            Region LIKE '%' + @search + '%' OR
            Gender LIKE '%' + @search + '%' OR
            Branch LIKE '%' + @search + '%' OR
            CreatedBy LIKE '%' + @search + '%';
    ";

            List<EmployeeDetails_Model> list = new List<EmployeeDetails_Model>();

            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@search", "%" + search + "%");

                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        EmployeeDetails_Model emp = new EmployeeDetails_Model();
                        emp.EmployeeId = dt.Rows[i]["EmployeeId"].ToString();
                        emp.Password = dt.Rows[i]["EmployeePassword"].ToString();
                        emp.Name = dt.Rows[i]["Name"].ToString();
                        emp.MobileNumber = dt.Rows[i]["MobileNumber"].ToString();
                        emp.Designation = dt.Rows[i]["Designation"].ToString();
                        emp.Region = dt.Rows[i]["Region"].ToString();
                        emp.Gender = dt.Rows[i]["Gender"].ToString();
                        emp.Branch = dt.Rows[i]["Branch"].ToString();
                        emp.CreatedDate = Convert.ToDateTime(dt.Rows[i]["CreatedDate"]);
                        emp.CreatedBy = dt.Rows[i]["CreatedBy"].ToString();
                        list.Add(emp);
                    }
                }
                conn.Close();
            }
            return list;
        }
        public (string, int) insertBranch(BranchDetails_Models branch)
        {
            string message = string.Empty;
            int status = 0;

            try
            {
                string query = @"INSERT INTO BranchDetails
            ([BranchName], [BranchLocation], [CreatedBy], [IssueDate])
            VALUES (@BranchName, @BranchLocation, @CreatedBy,@IssueDate)";

                using (SqlConnection conn = new SqlConnection(strcon))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Branchname", branch.BranchName);
                        cmd.Parameters.AddWithValue("@BranchLocation", branch.BranchLocation);
                        cmd.Parameters.AddWithValue("@IssueDate", branch.IssueDate);
                        cmd.Parameters.AddWithValue("@CreatedBy", branch.CreatedBy);

                        int k = cmd.ExecuteNonQuery();
                        if (k > 0)
                        {
                            status = k;
                            message = "Branch Details Inserted Successfully";
                        }
                    }
                    conn.Close();

                }

            }
            catch (Exception e)
            {
                message = e.Message;
            }

            return (message, status);

        }
        public (string, int) insertDepartment(DepartmentDetails_Models dept)
        {
            string message = string.Empty;
            int status = 0;

            try
            {
                string query = @"INSERT INTO DepartmentDetails
            ([DepartmentName], [DepartmentLocation], [CreatedBy], [IssueDate])
            VALUES (@DepartmentName, @DepartmentLocation, @CreatedBy,@IssueDate)";

                using (SqlConnection conn = new SqlConnection(strcon))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@DepartmentName", dept.DepartmentName);
                        cmd.Parameters.AddWithValue("@DepartmentLocation", dept.DepartmentLocation);
                        cmd.Parameters.AddWithValue("@IssueDate", dept.IssueDate);
                        cmd.Parameters.AddWithValue("@CreatedBy", dept.CreatedBy);

                        int k = cmd.ExecuteNonQuery();
                        if (k > 0)
                        {
                            status = k;
                            message = "Department Details Inserted Successfully";
                        }
                    }
                    conn.Close();

                }

            }
            catch (Exception e)
            {
                message = e.Message;
            }

            return (message, status);

        }
        public List<BranchDetails_Models> getddlbranches()
        {

            List<BranchDetails_Models> list = new List<BranchDetails_Models>();

            string query = $@"select * from BranchDetails";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        BranchDetails_Models branch = new BranchDetails_Models();
                        branch.Id = Convert.ToInt32(dt.Rows[i]["Id"]);
                        branch.BranchName = dt.Rows[i]["BranchName"].ToString();
                        branch.BranchLocation = dt.Rows[i]["BranchLocation"].ToString();
                        branch.CreatedBy =dt.Rows[i]["CreatedBy"].ToString();
                        branch.IssueDate = Convert.ToDateTime(dt.Rows[i]["IssueDate"]);

                        list.Add(branch);
                    }

                }
                conn.Close();
            }
            return list;
        }
        public List<DepartmentDetails_Models> getddldepartment()
        {

            List<DepartmentDetails_Models> list = new List<DepartmentDetails_Models>();

            string query = $@"select * from DepartmentDetails";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        DepartmentDetails_Models dept = new DepartmentDetails_Models();
                        dept.Id = Convert.ToInt32(dt.Rows[i]["Id"]);
                        dept.DepartmentName = dt.Rows[i]["DepartmentName"].ToString();
                        dept.DepartmentLocation = dt.Rows[i]["DepartmentLocation"].ToString();
                        dept.CreatedBy = dt.Rows[i]["CreatedBy"].ToString();
                        dept.IssueDate = Convert.ToDateTime(dt.Rows[i]["IssueDate"]);

                        list.Add(dept);
                    }

                }
                conn.Close();
            }
            return list;
        }
        public List<MsagRecords_Model> getEmployeeMsgById(string search)
        {
            string query = @"
        SELECT 
            Id,
            EmployeeId,
            EmployeePassword,
            Name,
            MobileNumber,
            Designation,
            Region,
            Gender,
            Branch,
            CreatedDate,
            CreatedBy,
            Message
        FROM MsgDetails
        WHERE 
            EmployeeId LIKE @search OR
            Name LIKE @search OR
            MobileNumber LIKE @search OR
            Designation LIKE @search OR
            Region LIKE @search OR
            Gender LIKE @search OR
            Branch LIKE @search OR
            CreatedBy LIKE @search OR
            Message LIKE @search;
    ";

            List<MsagRecords_Model> list = new List<MsagRecords_Model>();

            using (SqlConnection conn = new SqlConnection(strcon))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@search", "%" + search + "%");
                conn.Open();

                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        list.Add(new MsagRecords_Model
                        {
                            EmployeeId = dr["EmployeeId"].ToString(),
                            Password = dr["EmployeePassword"].ToString(),
                            Name = dr["Name"].ToString(),
                            MobileNumber = dr["MobileNumber"].ToString(),
                            Designation = dr["Designation"].ToString(),
                            Region = dr["Region"].ToString(),
                            Gender = dr["Gender"].ToString(),
                            Branch = dr["Branch"].ToString(),
                            CreatedDate = Convert.ToDateTime(dr["CreatedDate"]),
                            CreatedBy = dr["CreatedBy"].ToString(),
                            Message = dr["Message"].ToString()
                        });
                    }
                }
            }

            return list;
        }
        public List<MsagRecords_Model> getDepartmentmsgById(string Designation)
        {
            List<MsagRecords_Model> list = new List<MsagRecords_Model>();


            string query = $@"select * from MsgDetails where Designation='{Designation}'";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        MsagRecords_Model emp = new MsagRecords_Model();
                        emp.Id = Convert.ToInt32(dt.Rows[i]["Id"]);
                        emp.EmployeeId = dt.Rows[i]["EmployeeId"].ToString();
                        emp.Password = dt.Rows[i]["EmployeePassword"].ToString();
                        emp.Name = dt.Rows[i]["Name"].ToString();
                        emp.MobileNumber = dt.Rows[i]["MobileNumber"].ToString();
                        emp.Designation = dt.Rows[i]["Designation"].ToString();
                        emp.Region = dt.Rows[i]["Region"].ToString();
                        emp.Gender = dt.Rows[i]["Gender"].ToString();
                        emp.Branch = dt.Rows[i]["Branch"].ToString();
                        emp.Message = dt.Rows[i]["Message"].ToString();

                        list.Add(emp);
                    }
                }
                conn.Close();
            }
            return list;

        }
        public List<MsagRecords_Model> getBranchesmsgById(string Branch)
        {
            List<MsagRecords_Model> list = new List<MsagRecords_Model>();


            string query = $@"select * from MsgDetails where Branch='{Branch}'";
            using (SqlConnection conn = new SqlConnection(strcon))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter adpt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adpt.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        MsagRecords_Model emp = new MsagRecords_Model();
                        emp.Id = Convert.ToInt32(dt.Rows[i]["Id"]);
                        emp.Password = dt.Rows[i]["EmployeePassword"].ToString();
                        emp.Name = dt.Rows[i]["Name"].ToString();
                        emp.MobileNumber = dt.Rows[i]["MobileNumber"].ToString();
                        emp.Designation = dt.Rows[i]["Designation"].ToString();
                        emp.Region = dt.Rows[i]["Region"].ToString();
                        emp.Gender = dt.Rows[i]["Gender"].ToString();
                        emp.Branch = dt.Rows[i]["Branch"].ToString();
                        emp.Message = dt.Rows[i]["Message"].ToString();


                        list.Add(emp);
                    }
                }
                conn.Close();
            }
            return list;

        }


    }
}



    