<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddminPage.aspx.cs" Inherits="UnionBank_UB_.WebPages.AddminPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Union Bank | Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" rel="stylesheet" />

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
            flex-wrap: wrap;
            gap: 1.5rem;
            padding: 2rem;
        }

        .sidebar {
            flex: 1 1 250px;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(12px);
            border-radius: 1rem;
            padding: 1rem;
            color: var(--dark);
            min-width: 240px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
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

        h1 {
            color: var(--primary);
            margin-bottom: 1rem;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .lbltext {
            font-weight: bold;
            color: darkblue;
            padding: 5px;
        }


        .card {
            background: var(--white);
            border-radius: 0.8rem;
            padding: 1rem;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            transition: transform 0.2s ease;
        }


            .card:hover {
                transform: translateY(-4px);
            }

            .card i {
                font-size: 2rem;
                margin-bottom: 0.5rem;
                color: var(--secondary);
            }

            .card h3 {
                margin-bottom: 0.3rem;
                color: var(--primary);
            }

        .activity-list {
            margin-top: 2rem;
        }

        .activity {
            background: var(--white);
            border-left: 5px solid var(--secondary);
            margin-bottom: 1rem;
            padding: 1rem;
            border-radius: 0.5rem;
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
        }

            .activity h4 {
                margin-bottom: 0.3rem;
                color: var(--primary);
            }

        footer {
            text-align: center;
            padding: 1rem;
            color: #e2e8f0;
            font-size: 0.9rem;
            background: rgba(255, 255, 255, 0.1);
            margin-top: auto;
        }
        /* Smooth fade-up animation for modal */
        .modal.fade .modal-dialog {
            transform: translateY(20px);
            transition: transform 0.3s ease-out, opacity 0.3s ease-out;
        }

        .modal.show .modal-dialog {
            transform: translateY(0);
        }

        /* Improve focus outline */
        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.25);
        }

        /* Floating label tweaks */
        .form-floating > label {
            color: #475569;
            font-weight: 500;
        }

        .form-floating > .form-control:focus ~ label {
            color: #1e3a8a;
        }

        /* Buttons hover animation */
        .btn:hover {
            transform: translateY(-1px);
            transition: all 0.2s ease-in-out;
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
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <header>
            <div class="logo"><i class="fas fa-landmark"></i>Union Bank Admin</div>
            <div class="header-right">

                <asp:Button ID="btnadminprofile" runat="server" Text="Admin" CssClass="btn-profile" OnClick="btnprofile_Click2" />
                
                <asp:Button ID="btnempprofile" runat="server" Text="Employee" CssClass="btn-profile" OnClick="btnempprofile_Click1"/>

                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click" />
            </div>
        </header>

        <div class="dashboard-container">
            <nav class="sidebar">
                <ul>
                    <li><a href="#" class="active"><i class="fas fa-home"></i>Dashboard</a></li>
                    <li><a href="EmployeeDetailsReport.aspx"><i class="fas fa-users"></i>Employees</a></li>
                    <li><a href="EventsPage.aspx"><i class="fas fa-calendar-check"></i>Events</a></li>
                    <li><a href="Reports.aspx"><i class="fas fa-chart-line"></i>Reports</a></li>
                    <li><a href="MsgSentRecords.aspx"><i class="fas fa-envelope"></i>Messages</a></li>
                    <li><a href="msgpage.aspx"><i class="fas fa-building"></i>Information</a></li>
                </ul>
            </nav>

            <section class="content">
                <h1>Welcome,
                    <asp:Label ID="lbladminname" runat="server" Text=""></asp:Label>
                    👋</h1>
                <p>Manage bank operations, employees, and reports efficiently from this dashboard.</p>

                <div class="cards">
                    <div class="card">
                        <i class="fas fa-users"></i>
                        <h3>
                            <asp:Label ID="lblcount" runat="server" Text=""></asp:Label></h3>
                        <p>Employees</p>
                    </div>
                    <div class="card">
                        <i class="fas fa-building"></i>
                        <h3>
                            <asp:Label ID="countbranch" runat="server" Text=""></asp:Label></h3>

                        <p>Branches</p>
                    </div>
                    <div class="card">
                        <i class="fas fa-chart-bar"></i>
                        <h3>
                            <asp:Label ID="countdept" runat="server" Text=""></asp:Label></h3>

                        <p>Department </p>
                    </div>
                    <div class="card">
                        <i class="fas fa-wallet"></i>
                        <h3>₹5.2M</h3>
                        <p>Transactions</p>
                    </div>
                </div>
                <div class="activity-list container mt-4">
                    <h2 class="mb-4 " style="color: darkblue">Manage Organization</h2>

                    <!-- Buttons to Open Popups -->
                    <div class="d-flex gap-3">
                        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addBranchModal">
                            <i class="fa-solid fa-building"></i>Add Branch
                        </button>

                        <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#addDeptModal">
                            <i class="fa-solid fa-sitemap"></i>Add Department
                        </button>
                       
                    </div>
                </div>
                <div class="activity-list">
                    <h2>Recent Activities</h2>
                    <div class="activity">
                        <h4>Employee Joined</h4>
                        <p>New employee added to the Vizag branch (2 hours ago).</p>
                    </div>
                    <div class="activity">
                        <h4>Report Uploaded</h4>
                        <p>Quarterly performance report added by Manager (Yesterday).</p>
                    </div>
                    <div class="activity">
                        <h4>Branch Performance Update</h4>
                        <p>Metrics updated for Srikakulam branch (3 days ago).</p>
                    </div>
                </div>





                <div class="modal fade" id="addBranchModal" tabindex="-1" aria-labelledby="addBranchLabel" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered modal-md">
                        <div class="modal-content border-0 shadow-lg rounded-4 overflow-hidden">

                            <!-- Header -->
                            <div class="modal-header text-white border-0" style="background: linear-gradient(135deg, #1e3a8a, #2563eb);">
                                <h5 class="modal-title fw-semibold" id="addBranchLabel">
                                    <i class="fa-solid fa-building-circle-plus me-2"></i>Add New Branch
                                </h5>
                                <button type="button" class="btn-close btn-close-white shadow-none" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>

                            <!-- Body -->
                            <div class="modal-body p-4 bg-light-subtle">
                                <div class="p-3 rounded-3" style="background: rgba(255,255,255,0.85); backdrop-filter: blur(8px);">

                                    <asp:Label ID="lblBranchMsg" runat="server" ForeColor="Red" CssClass="fw-semibold d-block mb-2 text-center"></asp:Label>

                                    <div class="form-floating mb-3">
                                        <asp:TextBox ID="txtBranchName" runat="server" CssClass="form-control rounded-3 shadow-sm" placeholder="Branch Name"></asp:TextBox>
                                        <label for="txtBranchName"><i class="fa-solid fa-building me-1 text-primary"></i>Branch Name</label>
                                    </div>

                                    <div class="form-floating mb-3">
                                        <asp:TextBox ID="txtBranchLocation" runat="server" CssClass="form-control rounded-3 shadow-sm" placeholder="Branch Location"></asp:TextBox>
                                        <label for="txtBranchLocation"><i class="fa-solid fa-map-marker-alt me-1 text-danger"></i>Branch Location</label>
                                    </div>

                                </div>

                            </div>


                            <!-- Footer -->
                            <div class="modal-footer d-flex justify-content-between border-0 p-3">
                                <asp:Button ID="btnAddBranch" runat="server" Text="Add Branch" CssClass="btn btn-success px-4 py-2 fw-semibold shadow-sm rounded-3" OnClick="btnAddBranch_Click" />
                                <button type="button" class="btn btn-outline-secondary px-4 py-2 fw-semibold rounded-3" data-bs-dismiss="modal">
                                    <i class="fa-solid fa-xmark me-1"></i>Cancel
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="modal fade" id="addDeptModal" tabindex="-1" aria-labelledby="addDeptLabel" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered modal-md">
                        <div class="modal-content border-0 shadow-lg rounded-4 overflow-hidden">

                            <!-- Header -->
                            <div class="modal-header text-white border-0" style="background: linear-gradient(135deg, #15803d, #16a34a);">
                                <h5 class="modal-title fw-semibold" id="addDeptLabel">
                                    <i class="fa-solid fa-sitemap me-2"></i>Add New Department
                                </h5>
                                <button type="button" class="btn-close btn-close-white shadow-none" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>

                            <!-- Body -->
                            <div class="modal-body p-4 bg-light-subtle">
                                <div class="p-3 rounded-3" style="background: rgba(255,255,255,0.85); backdrop-filter: blur(8px);">

                                    <asp:Label ID="lblDeptMsg" runat="server" ForeColor="Red" CssClass="fw-semibold d-block mb-2 text-center"></asp:Label>

                                    <!-- Department Name -->
                                    <div class="form-floating mb-3">
                                        <asp:TextBox ID="txtDeptName" runat="server" CssClass="form-control rounded-3 shadow-sm" placeholder="Department Name"></asp:TextBox>
                                        <label for="txtDeptName"><i class="fa-solid fa-building-user me-1 text-success"></i>Department Name</label>
                                    </div>

                                    <!-- Branch Dropdown -->
                                    <div class="form-floating mb-3">
                                        <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-select rounded-3 shadow-sm" aria-label="Select Branch">
                                            <asp:ListItem Value="0">-- Select Branch --</asp:ListItem>
                                        </asp:DropDownList>
                                        <label for="ddlBranch"><i class="fa-solid fa-code-branch me-1 text-primary"></i>Select Branch</label>
                                    </div>

                                </div>
                            </div>

                            <!-- Footer -->
                            <div class="modal-footer d-flex justify-content-between border-0 p-3">
                                <asp:Button ID="btnAddDept" runat="server" Text="Add Department" CssClass="btn btn-success px-4 py-2 fw-semibold shadow-sm rounded-3" OnClick="btnAddDept_Click" />
                                <button type="button" class="btn btn-outline-secondary px-4 py-2 fw-semibold rounded-3" data-bs-dismiss="modal">
                                    <i class="fa-solid fa-xmark me-1"></i>Cancel
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Add Mobile Number Modal -->
                

                <!-- Trigger Button -->


                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

            </section>
        </div>

        <footer>© 2025 Union Bank | Designed for Admin Control | All Rights Reserved</footer>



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


    </form>
</body>
</html>

