<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MsgSentRecords.aspx.cs" Inherits="UnionBank_UB_.WebPages.MsgSentRecords" %>

<!DOCTYPE html>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Union Bank | Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #10b981;
            --light: #f8fafc;
            --white: #ffffff;
            --dark: #0f172a;
            --accent: #f59e0b;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: var(--dark);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        /* HEADER */
        header {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            color: var(--white);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 10;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.6rem;
        }

            .logo i {
                color: var(--accent);
            }

        .btn-profile, .btn-logout {
            background: var(--accent);
            color: var(--white);
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

            .btn-logout:hover, .btn-profile:hover {
                background: #d97706;
            }

        /* LAYOUT */
        .dashboard-container {
            display: flex;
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
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(14px);
            border-radius: 1rem;
            padding: 1.5rem 1rem;
            box-shadow: 0 6px 14px rgba(0,0,0,0.15);
            height: calc(100vh - 140px);
            position: sticky;
            top: 90px;
            overflow-y: auto;
        }

            .sidebar ul {
                list-style: none;
                padding: 0;
            }

            .sidebar li {
                margin: 0.5rem 0;
            }

            .sidebar a {
                display: flex;
                align-items: center;
                gap: 0.75rem;
                text-decoration: none;
                color: var(--dark);
                padding: 0.8rem 1rem;
                border-radius: 0.6rem;
                transition: all 0.3s ease;
            }

                .sidebar a:hover, .sidebar a.active {
                    background: var(--primary);
                    color: var(--white);
                    transform: translateX(5px);
                }

        /* CONTENT AREA */
        .content-area {
            flex: 1;
            background: rgba(255, 255, 255, 0.25);
            border-radius: 1rem;
            backdrop-filter: blur(10px);
            padding: 2rem;
            box-shadow: 0 4px 18px rgba(0,0,0,0.15);
            animation: fadeIn 0.6s ease;
        }

        .content-header {
            text-align: center;
            margin-bottom: 2rem;
        }

            .content-header h2 {
                color: var(--primary);
                font-weight: 700;
            }
            .filters-section {
    display: flex;
    flex-wrap: wrap;
    gap: 1.5rem;
    background: rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(8px);
    padding: 1.5rem 2rem;
    border-radius: 1rem;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    margin-bottom: 2rem;
}

.filter-group {
    display: flex;
    flex-direction: column;
    flex: 1 1 250px;
}

.lbl {
    font-weight: 600;
    color: var(--dark);
    margin-bottom: 0.5rem;
}

.form-control {
    padding: 0.6rem 0.8rem;
    border-radius: 0.5rem;
    border: 1px solid #ccc;
    font-size: 0.95rem;
    transition: 0.3s;
}

    .form-control:focus {
        border-color: var(--primary);
        box-shadow: 0 0 6px rgba(30,58,138,0.2);
        outline: none;
    }


        /* GRIDVIEW TABLE */
        .table {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 12px;
            background: rgba(255,255,255,0.95);
        }

            .table th {
                background: var(--primary);
                color: #fff;
                text-align: center;
                padding: 12px;
                font-weight: 600;
            }

            .table td {
                text-align: center;
                padding: 10px;
                border-bottom: 1px solid #ddd;
            }

            .table tr:hover {
                background-color: rgba(16,185,129,0.12);
            }

        /* FOOTER */
        footer {
            text-align: center;
            padding: 1rem;
            color: #e2e8f0;
            font-size: 0.9rem;
            background: rgba(255, 255, 255, 0.15);
            margin-top: auto;
        }

        /* ANIMATIONS */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 992px) {
            .dashboard-container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                position: relative;
                height: auto;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <header>
            <div class="logo"><i class="fas fa-landmark"></i>Union Bank Admin</div>
            <div>
                <asp:Button ID="btnprofile" runat="server" Text="Admin" CssClass="btn-profile" OnClick="btnprofile_Click" />
                  <asp:Button ID="btnempprofile" runat="server" Text="Employee" CssClass="btn-profile" OnClick="btnempprofile_Click" />
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click1" />
            </div>
        </header>

        <!-- MAIN DASHBOARD -->
        <div class="dashboard-container">
            <!-- SIDEBAR -->
            <nav class="sidebar">
                <ul>
                    <li><a href="AddminPage.aspx"><i class="fas fa-home"></i>Dashboard</a></li>
                    <li><a href="EmployeeDetailsReport.aspx"><i class="fas fa-users"></i>Employees</a></li>
                    <li><a href="EventsPage.aspx"><i class="fas fa-calendar-check"></i>Events</a></li>
                    <li><a href="Reports.aspx"><i class="fas fa-chart-line"></i>Reports</a></li>
                    <li><a href="MsgSentRecords.aspx" class="active"><i class="fas fa-envelope"></i>Messages</a></li>
                    <li><a href="msgpage.aspx"><i class="fas fa-building"></i>Information</a></li>
                </ul>
            </nav>

            <section class="content">
                <section class="page-header">
                    <h1>Employee Message Reports</h1>
                   
                </section>

                <section class="filters-section">
                    <div class="filter-group">
                        <asp:Label ID="lblsearch" runat="server" Text="Search Employees" CssClass="lbl"></asp:Label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name, ID, or department..." OnTextChanged="txtSearch_TextChanged" AutoPostBack="true" ></asp:TextBox>
                    </div>

                    <div class="filter-group">
                        <asp:Label ID="lbldepartment" runat="server" Text="Department" CssClass="lbl"></asp:Label>
                        <asp:DropDownList ID="ddldepartment" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddldepartment_SelectedIndexChanged" AutoPostBack="true" >
                        </asp:DropDownList>
                    </div>

                    <div class="filter-group">
                        <asp:Label ID="Label1" runat="server" Text="Branches" CssClass="lbl"></asp:Label>
                        <asp:DropDownList ID="ddlbranches" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlbranches_SelectedIndexChanged" AutoPostBack="true" >
                        </asp:DropDownList>
                    </div>
                

                

            </section>
            <!-- CONTENT -->
            <div class="content-area">
                <div class="content-header">
                    <h2><i class="fas fa-envelope-open-text"></i>Message Sent Records</h2>
                    <p style="color: #475569;">Track messages sent to employees across all branches.</p>
                </div>
                <asp:GridView ID="gvmsgdata" runat="server" CssClass="table" AutoGenerateColumns="false">
                    <Columns>
                        <asp:TemplateField HeaderText="Sno">
                            <ItemTemplate>
                                <asp:Label ID="EmployeeId" runat="server" Text='<%# Container.DataItemIndex+1%>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate>
                                <asp:Label ID="Name" runat="server" Text='<%# Bind("Name") %>'></asp:Label>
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
                        <asp:TemplateField HeaderText="Message">
                            <ItemTemplate>
                                <asp:Label ID="Message" runat="server" Text='<%# Bind("Message") %>' ForeColor="ForestGreen" Font-Bold="true"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            </section>
        </div>

        <!-- FOOTER -->
        <footer>
            © 2025 Union Bank | Admin Dashboard | All Rights Reserved
        </footer>
        <div class="modal fade" id="adminModal" tabindex="-1" aria-labelledby="adminModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content shadow-lg border-0 rounded-4">

                    <!-- Header -->
                    <div class="modal-header text-white rounded-top-4" style="background-color: darkblue">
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
                                style="width: 120px; height: 120px;" />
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
                        <button type="button" class="btn btn-outline-secondary rounded-pill px-4" data-bs-dismiss="modal">
                            <i class="fas fa-times me-1"></i>Close
                        </button>
                    </div>

                </div>
            </div>
        </div>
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

        <!-- AUTO ACTIVE SIDEBAR -->
        <script>
            document.querySelectorAll('.sidebar a').forEach(link => {
                if (link.href === window.location.href) link.classList.add('active');
            });
        </script>
    </form>
</body>
</html>

