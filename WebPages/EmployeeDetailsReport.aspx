<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeeDetailsReport.aspx.cs" Inherits="UnionBank_UB_.WebPages.EmployeeDetailsReport" %>

<!DOCTYPE html>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Union Bank | Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #10b981;
            --light: #f8fafc;
            --white: #ffffff;
            --dark: #0f172a;
            --accent: #f59e0b;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: var(--dark);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* HEADER */
        header {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            color: var(--white);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

            .logo i {
                color: var(--accent);
            }

        .header-right {
            display: flex;
            gap: 1rem;
            align-items: center;
        }

        .btn-logout, .btn-profile {
            background: var(--accent);
            color: var(--white);
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s ease;
        }

            .btn-logout:hover {
                background: #d97706;
            }

        /* DASHBOARD LAYOUT */
        .dashboard-container {
            display: flex;
            flex-direction: row;
            gap: 1.5rem;
            padding: 2rem;
            flex: 1;
            width: 100%;
            max-width: 1400px;
            margin: 0 auto;
        }

        /* SIDEBAR */
        .sidebar {
            width: 250px;
            flex-shrink: 0;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(12px);
            border-radius: 1rem;
            padding: 1rem;
            color: var(--dark);
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            height: calc(100vh - 140px);
            position: sticky;
            top: 90px;
            overflow-y: auto;
        }

            .sidebar ul {
                list-style: none;
            }

            .sidebar li {
                margin: 0.4rem 0;
            }

            .sidebar a {
                display: flex;
                align-items: center;
                gap: 0.75rem;
                text-decoration: none;
                padding: 0.8rem 1rem;
                color: var(--dark);
                border-radius: 0.5rem;
                transition: background 0.3s ease, color 0.3s ease;
            }

                .sidebar a:hover, .sidebar a.active {
                    background: var(--primary);
                    color: var(--white);
                }

        /* CONTENT */
        .content {
            flex: 1;
            background: rgba(255, 255, 255, 0.3);
            border-radius: 1rem;
            padding: 2rem;
            color: var(--dark);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            min-width: 0;
            overflow-x: auto;
        }

        /* TABLE */
        .table {
            width: 100%;
            border-collapse: collapse;
            background: var(--white);
            border-radius: 0.75rem;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

            .table th, .table td {
                padding: 0.9rem 1rem;
                border-bottom: 1px solid #e5e7eb;
                text-align: left;
            }

            .table th {
                background: var(--primary);
                color: var(--white);
                font-weight: 600;
            }

            .table tr:hover {
                background: rgba(16, 185, 129, 0.1);
            }

        .action-links i {
            cursor: pointer;
            font-size: 1.1rem;
        }

        /* FOOTER */
        footer {
            text-align: center;
            padding: 1rem;
            color: #e2e8f0;
            font-size: 0.9rem;
            background: rgba(255, 255, 255, 0.1);
            margin-top: auto;
        }

        /* RESPONSIVE */
        @media (max-width: 992px) {
            .dashboard-container {
                flex-direction: column;
                padding: 1rem;
            }

            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
                top: 0;
            }

            .content {
                padding: 1.5rem;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <header>
            <div class="logo"><i class="fas fa-landmark"></i>Union Bank Admin</div>
            <div class="header-right">

                <asp:Button ID="btnprofile" runat="server" Text="Admin" CssClass="btn-profile"  OnClick="btnprofile_Click"/>
                  <asp:Button ID="btnempprofile" runat="server" Text="Employee" CssClass="btn-profile" OnClick="btnempprofile_Click" />
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click1" />
            </div>
        </header>

        <div class="dashboard-container">
            <nav class="sidebar">
                <ul>
                    <li><a href="AddminPage.aspx" ><i class="fas fa-home"></i>Dashboard</a></li>
                    <li><a href="EmployeeDetailsReport.aspx"class="active"><i class="fas fa-users"></i>Employees</a></li>
                    <li><a href="EventsPage.aspx"><i class="fas fa-calendar-check"></i>Events</a></li>
                    <li><a href="Reports.aspx"><i class="fas fa-chart-line"></i>Reports</a></li>
                    <li><a href="MsgSentRecords.aspx"><i class="fas fa-envelope"></i>Messages</a></li>
                    <li><a href="msgpage.aspx"><i class="fas fa-building"></i>Information</a></li>
                </ul>
            </nav>

            <div class="content">
                <h2 style="margin-bottom: 1rem;">Employee Details</h2>
                <asp:GridView ID="gvemployee" runat="server" CssClass="table" AutoGenerateColumns="false" OnRowCommand="gvemployee_RowCommand2" OnRowDeleting="gvemployee_RowDeleting2" OnRowEditing="gvemployee_RowEditing2"> 
                    <Columns>
                        
                        <asp:TemplateField HeaderText="Sno">
                            <ItemTemplate>
                                <asp:Label ID="EmployeeId" runat="server" Text='<%#Container.DataItemIndex+1 %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate>
                                <asp:Label ID="name" runat="server" Text='<%# Bind("Name") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="MobileNumber">
                            <ItemTemplate>
                                <asp:Label ID="MobileNumber" runat="server" Text='<%# Bind("MobileNumber") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Designation">
                            <ItemTemplate>
                                <asp:Label ID="Designation" runat="server" Text='<%# Bind("Designation") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Region">
                            <ItemTemplate>
                                <asp:Label ID="Region" runat="server" Text='<%# Bind("Region") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Gender">
                            <ItemTemplate>
                                <asp:Label ID="Gender" runat="server" Text='<%# Bind("Gender") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Branch">
                            <ItemTemplate>
                                <asp:Label ID="Branch" runat="server" Text='<%# Bind("Branch") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="Edit" runat="server" CommandName="Edit" CommandArgument='<%# Bind("EmployeeId") %>'><i class="fas fa-edit" style="color:forestgreen;padding:5px"></i></asp:LinkButton>
                              
                                <asp:LinkButton ID="Delete" runat="server" CommandName="Delete"  CommandArgument='<%# Bind("EmployeeId") %>' OnClientClick="return validatedelete()"><i class="fas fa-trash" style="color:darkred;padding:5px" ></i></asp:LinkButton>
                                <asp:LinkButton ID="View" runat="server" CommandName="View" CommandArgument='<%# Bind("EmployeeId") %>'><i class="fas fa-eye" style="color:cornflowerblue;padding:5px"></i></asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
              <asp:Label ID="lblmsg" runat="server" Text="" CssClass="lblmsg"></asp:Label>

        </div>

         <div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="modalLabel" aria-hidden="true">
     <div class="modal-dialog modal-dialog-centered modal-lg">
         <div class="modal-content shadow-lg border-0 rounded-4">

             <!-- Header -->
             <div class="modal-header text-white" style="background-color:darkblue">
                 <h5 class="modal-title" id="modalLabel">Edit Details</h5>
                 <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
             </div>

             <!-- Body -->
             <div class="modal-body p-4">

                 <div class="container-fluid">
                     <div class="row g-3">

                         <!-- Name -->
                         <div class="col-md-6">
                             <label for="txtname" class="form-label"><i class="fas fa-user text-primary me-1"></i>Name</label>
                             <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
                         </div>

                         <!-- Mobile -->
                         <div class="col-md-6">
                             <label for="txtmobileno" class="form-label"><i class="fas fa-phone text-success me-1"></i>Mobile Number</label>
                             <asp:TextBox ID="txtmobileno" runat="server" CssClass="form-control" placeholder="Enter mobile number"></asp:TextBox>
                         </div>

                         <!-- Designation -->
                         <div class="col-md-6">
                             <label for="ddldesignation" class="form-label"><i class="fas fa-briefcase text-warning me-1"></i>Designation</label>
                             <asp:DropDownList ID="ddldesignation" runat="server" CssClass="form-select">
                               
                             </asp:DropDownList>
                         </div>

                         <!-- Region -->
                         <div class="col-md-6">
                             <label for="txtregion" class="form-label"><i class="fas fa-building text-info me-1"></i>Region</label>
                             <asp:TextBox ID="txtregion" runat="server" CssClass="form-control" placeholder="Enter region"></asp:TextBox>
                         </div>

                         <!-- Branch -->
                         <div class="col-md-6">
                             <label for="ddlbranch" class="form-label"><i class="fas fa-map-marker-alt text-secondary me-1"></i>Branch</label>
                             <asp:DropDownList ID="ddlbranch" runat="server" CssClass="form-select">
                                 
                             </asp:DropDownList>
                         </div>

                         <!-- Gender -->
                         <div class="col-md-6">
                             <label class="form-label"><i class="fas fa-venus-mars text-pink me-1"></i>Gender</label><br />
                             <asp:RadioButton ID="rbmale" runat="server" Text="Male" CssClass="form-check-input me-2" GroupName="Gender" />
                             <asp:RadioButton ID="rbfemale" runat="server" Text="Female" CssClass="form-check-input me-2" GroupName="Gender" />
                             <asp:RadioButton ID="rbothers" runat="server" Text="Others" CssClass="form-check-input" GroupName="Gender" />
                         </div>

                         <!-- File Upload -->
                         <div class="col-md-12">
                             <label for="fileUpload" class="form-label"><i class="fas fa-file-upload me-1"></i>Upload File</label>
                             <asp:FileUpload ID="fileUpload" runat="server" CssClass="form-control" />
                         </div>

                     </div>
                 </div>

             </div>

             <!-- Footer -->
             <div class="modal fade" id="employeeModal" tabindex="-1" aria-labelledby="employeeModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content shadow-lg border-0 rounded-4">

            <!-- Header -->
            <div class="modal-header text-white rounded-top-4" style="background-color: darkgreen">
                <h5 class="modal-title d-flex align-items-center" id="employeeModalLabel">
                    <i class="fas fa-user me-2"></i>Employee Profile
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- Body -->
            <div class="modal-body p-4">

                <!-- Profile Header -->
                <div class="text-center mb-4">
                    <img src="https://cdn-icons-png.flaticon.com/512/921/921071.png"
                        alt="Employee Image" class="rounded-circle border border-3 border-success"
                        style="width: 120px; height: 120px;" />
                    <h5 class="mt-3 text-success fw-bold">
                        <asp:Label ID="lblempname" runat="server" Text="Employee Name"></asp:Label>
                    </h5>
                    <p class="text-muted mb-0">
                        <asp:Label ID="lblempdesignation" runat="server" Text="Employee Role"></asp:Label>
                    </p>
                </div>

                <!-- Details Section -->
                <div class="row g-3">
                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-id-card me-2 text-primary"></i>Name:</strong>
                            <asp:Label ID="emplblname" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-phone-alt me-2 text-success"></i>Mobile:</strong>
                            <asp:Label ID="emplblmobile" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-map-marker-alt me-2 text-danger"></i>Region:</strong>
                            <asp:Label ID="emplblregion" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-venus-mars me-2 text-pink"></i>Gender:</strong>
                            <asp:Label ID="emplblgender" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-building me-2 text-warning"></i>Branch:</strong>
                            <asp:Label ID="emplblbranch" runat="server" Text=""></asp:Label>
                        </div>
                    </div>
                </div>

            </div>

            <!-- Footer -->
            <div class="modal-footer border-0">
                <button type="button" class="btn btn-outline-secondary rounded-pill px-4" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>Close
                </button>
            </div>

        </div>
    </div>
</div>
             <div class="modal-footer border-0">
                 <asp:Button ID="btnupdate" runat="server" Text="Update" CssClass="btn btn-gradient w-50 fw-bold" OnClick="btnupdate_Click" />
                 <button type="button" class="btn btn-outline-secondary w-50" data-bs-dismiss="modal">Cancel</button>
             </div>

         </div>
     </div>
 </div>


 <div class="modal fade" id="viewmodel" tabindex="-1" aria-labelledby="viewModalLabel" aria-hidden="true">
     <div class="modal-dialog modal-dialog-centered modal-lg">
         <div class="modal-content shadow-lg border-0 rounded-4">
             <!-- Header -->
             <div class="modal-header text-white rounded-top-4 bg-header" style="background-color:darkblue">
                 <h5 class="modal-title d-flex align-items-center" id="viewModalLabel"><i class="fas fa-user-tie me-2"></i>Employee Details </h5>
                 <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
             </div>
             <!-- Body -->
             <div class="modal-body p-4">
                 <!-- Profile Header -->
                 <div class="text-center mb-4">
                     <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Admin Image" class="rounded-circle border border-3 border-primary" style="width: 120px; height: 120px;" />
                     <h5 class="mt-3 text-primary fw-bold">
                         <asp:Label ID="lblname" runat="server" Text="Sai Sree"></asp:Label></h5>
                     <p class="text-muted mb-0">
                         <asp:Label ID="lbldesignation" runat="server" Text="Administrator"></asp:Label>
                     </p>
                 </div>
                 <!-- Details Section -->
                 <div class="row g-3">
                     <div class="col-md-6">
                         <div class="p-3 border rounded-3 bg-light">
                             <strong><i class="fas fa-id-card me-2 text-primary"></i>Name:</strong>
                             <asp:Label ID="lblname1" runat="server" Text=""></asp:Label>
                         </div>
                     </div>
                     <div class="col-md-6">
                         <div class="p-3 border rounded-3 bg-light">
                             <strong><i class="fas fa-phone-alt me-2 text-success"></i>Mobile:</strong>
                             <asp:Label ID="lblmobileno" runat="server" Text=""></asp:Label>
                         </div>
                     </div>
                     <div class="col-md-6">
                         <div class="p-3 border rounded-3 bg-light">
                             <strong><i class="fas fa-map-marker-alt me-2 text-danger"></i>Region:</strong>
                             <asp:Label ID="lblregion" runat="server" Text=""></asp:Label>
                         </div>
                     </div>
                     <div class="col-md-6">
                         <div class="p-3 border rounded-3 bg-light">
                             <strong><i class="fas fa-venus-mars me-2 text-pink"></i>Gender:</strong>
                             <asp:Label ID="lblgender" runat="server" Text=""></asp:Label>
                         </div>
                     </div>
                     <div class="col-md-6">
                         <div class="p-3 border rounded-3 bg-light">
                             <strong><i class="fas fa-building me-2 text-warning"></i>Branch:</strong>
                             <asp:Label ID="lblbranch" runat="server" Text=""></asp:Label>
                         </div>
                     </div>
                 </div>
             </div>
             <!-- Footer -->
             <div class="modal-footer border-0">
                 <button type="button" class="btn btn-outline-secondary rounded-pill px-4" data-bs-dismiss="modal"><i class="fas fa-times me-1"></i>Close </button>
             </div>
         </div>
     </div>
 </div>

        <div class="modal fade" id="adminModal" tabindex="-1" aria-labelledby="adminModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content shadow-lg border-0 rounded-4">

            <!-- Header -->
            <div class="modal-header bg-gradient bg-primary text-white rounded-top-4">
                <h5 class="modal-title d-flex align-items-center" id="adminModalLabel">
                    <i class="fas fa-user-tie me-2"></i>Admin Profile
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- Body -->
            <div class="modal-body p-4">

                <!-- Profile Header -->
                <div class="text-center mb-4">
                    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                        alt="Admin Image" class="rounded-circle border border-3 border-primary"
                        style="width: 120px; height: 120px;"/>
                    <h5 class="mt-3 text-primary fw-bold">
                        <asp:Label ID="alblname" runat="server" Text=""></asp:Label></h5>
                    <p class="text-muted mb-0">
                        <asp:Label ID="albldesignation" runat="server" Text="Administrator"></asp:Label></p>
                </div>

                <!-- Details Section -->
                <div class="row g-3">
                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-id-card me-2 text-primary"></i>Name:</strong>
                            <asp:Label ID="alblname1" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-phone-alt me-2 text-success"></i>Mobile:</strong>
                            <asp:Label ID="alblmobile" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-map-marker-alt me-2 text-danger"></i>Region:</strong>
                            <asp:Label ID="alblregion" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-venus-mars me-2 text-pink"></i>Gender:</strong>
                            <asp:Label ID="alblgender" runat="server" Text=""></asp:Label>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="p-3 border rounded-3 bg-light">
                            <strong><i class="fas fa-building me-2 text-warning"></i>Branch:</strong>
                            <asp:Label ID="alblbranch" runat="server" Text=""></asp:Label>
                        </div>
                    </div>
                </div>

            </div>

            <!-- Footer -->
            <div class="modal-footer border-0">
                <button type="button" class="btn btn-outline-secondary rounded-pill px-4" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>Close
                </button>
            </div>

        </div>
    </div>
</div>

        <footer>
            © 2025 Union Bank | Designed for Admin Control | All Rights Reserved
        </footer>
    </form>
    <script>
        function validatedelete() {
            return confirm("Are you sure you want to delete this employee?");
        }
    </script>
</body>
</html>
