<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="UnionBank_UB_.WebPages.Reports" %>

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

        .dashboard-container {
            display: flex;
            flex-direction: row;
            gap: 1.5rem;
            padding: 2rem;
            max-width: 1400px; /* limits total dashboard width */
            margin: 0 auto; /* centers dashboard */
            width: 100%;
            flex-grow: 1;
        }

        /* SIDEBAR FIXED WIDTH */
        .sidebar {
            width: 260px; /* fixed sidebar width */
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(12px);
            border-radius: 1rem;
            padding: 1rem;
            color: var(--dark);
            height: calc(100vh - 140px); /* fits viewport height minus header/footer */
            position: sticky;
            top: 90px; /* keeps sidebar visible on scroll */
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            overflow-y: auto; /* scroll if menu is long */
        }

        /* MAIN CONTENT GROWS */
        .content {
            flex-grow: 1;
            background: rgba(255, 255, 255, 0.3);
            border-radius: 1rem;
            padding: 2rem;
            color: var(--dark);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            min-width: 0; /* prevents overflow */
            overflow-x: auto;
        }


        .sidebar ul {
            list-style: none;
        }

        .sidebar li {
            margin: 0.5rem 0;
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

        .content {
            flex: 3 1 700px;
            background: rgba(255, 255, 255, 0.3);
            border-radius: 1rem;
            padding: 2rem;
            color: var(--dark);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }



        footer {
            text-align: center;
            padding: 1rem;
            color: #e2e8f0;
            font-size: 0.9rem;
            background: rgba(255, 255, 255, 0.1);
            margin-top: auto;
        }

        @media (max-width: 768px) {
            .dashboard-container {
                flex-direction: column;
                padding: 1rem;
            }
        }

        .modal-content {
            animation: fadeInUp 0.4s ease-in-out;
        }

        @keyframes fadeInUp {
            from {
                transform: translateY(20px);
                opacity: 0;
            }

            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .bg-gradient {
            background: linear-gradient(135deg, #007bff, #0056b3);
        }

        .text-pink {
            color: #e83e8c;
        }

        :root {
            --primary: #1e3a8a;
            --secondary: #10b981;
            --light: #f8fafc;
            --white: #ffffff;
            --dark: #0f172a;
            --accent: #f59e0b;
        }

        /* PAGE HEADER */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: var(--primary);
            color: var(--white);
            padding: 1.2rem 2rem;
            border-radius: 0.75rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            margin-bottom: 1.5rem;
        }

            .page-header h1 {
                font-size: 1.5rem;
                font-weight: 600;
                letter-spacing: 0.5px;
            }

        .export-btn {
            background: var(--secondary);
            color: var(--white);
            padding: 0.6rem 1rem;
            border-radius: 0.5rem;
            font-weight: 500;
            border: none;
            cursor: pointer;
            transition: 0.3s;
        }

            .export-btn:hover {
                background: var(--accent);
            }

        /* FILTER SECTION */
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
                padding: 0.8rem 1rem;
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

        /* CONTENT AREA */
        .content {
            flex: 3 1 700px;
            background: rgba(255, 255, 255, 0.3);
            border-radius: 1rem;
            padding: 2rem;
            color: var(--dark);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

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
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <header>
            <div class="logo"><i class="fas fa-landmark"></i>Union Bank Admin</div>
            <div class="header-right">

                <asp:Button ID="btnprofile" runat="server" Text="Admin" CssClass="btn-profile" OnClick="btnprofile_Click" />
                  <asp:Button ID="btnempprofile" runat="server" Text="Employee" CssClass="btn-profile" OnClick="btnempprofile_Click" />
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click1" />
            </div>
        </header>

        <div class="dashboard-container">
            <nav class="sidebar">
                <ul>
                    <li><a href="AddminPage.aspx" ><i class="fas fa-home"></i>Dashboard</a></li>
                    <li><a href="EmployeeDetailsReport.aspx"><i class="fas fa-users"></i>Employees</a></li>
                    <li><a href="EventsPage.aspx"><i class="fas fa-calendar-check"></i>Events</a></li>
                    <li><a href="Reports.aspx" class="active"><i class="fas fa-chart-line"></i>Reports</a></li>
                    <li><a href="MsgSentRecords.aspx"><i class="fas fa-envelope"></i>Messages</a></li>
                    <li><a href="msgpage.aspx"><i class="fas fa-building"></i>Information</a></li>
                </ul>
            </nav>

            <section class="content">
                <section class="page-header">
                    <h1>Employee Details Reports</h1>
                    <asp:LinkButton ID="btnExport" runat="server" CssClass="export-btn">
        <i class="fas fa-download"></i> Export to PDF/Excel
                    </asp:LinkButton>
                </section>

                <section class="filters-section">
                    <div class="filter-group">
                        <asp:Label ID="lblsearch" runat="server" Text="Search Employees" CssClass="lbl"></asp:Label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name, ID, or department..." OnTextChanged="txtSearch_TextChanged" AutoPostBack="true"></asp:TextBox>
                    </div>

                    <div class="filter-group">
                        <asp:Label ID="lbldepartment" runat="server" Text="Department" CssClass="lbl"></asp:Label>
                        <asp:DropDownList ID="ddldepartment" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddldepartment_SelectedIndexChanged" AutoPostBack="true">
                            
                        </asp:DropDownList>
                    </div>

                    <div class="filter-group">
                        <asp:Label ID="lblbranch" runat="server" Text="Branches" CssClass="lbl"></asp:Label>
                        <asp:DropDownList ID="ddlbranches" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlbranches_SelectedIndexChanged" AutoPostBack="true">
                            
                        </asp:DropDownList>
                    </div>
                </section>

                <section class="reports-table">
                    <asp:GridView ID="gvemployee" runat="server" CssClass="table" AutoGenerateColumns="true"></asp:GridView>
                    <asp:GridView ID="gvbranch" runat="server" CssClass="table" AutoGenerateColumns="true"></asp:GridView>
                </section>

            </section>
        </div>

        <footer>
            © 2025 Union Bank | Designed for Admin Control | All Rights Reserved
        </footer>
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
        <div class="modal fade" id="adminModal" tabindex="-1" aria-labelledby="adminModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content shadow-lg border-0 rounded-4">

                    <!-- Header -->
                    <div class="modal-header text-white rounded-top-4" style="background-color:darkblue">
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
                                    <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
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



    </form>
</body>
</html>


