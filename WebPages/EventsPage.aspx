<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EventsPage.aspx.cs" Inherits="UnionBank_UB_.WebPages.EventsPage" %>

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
            backdrop-filter: blur(12px);
            border-radius: 1rem;
            padding: 1rem;
            color: var(--dark);
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 90px;
            height: calc(100vh - 140px);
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

        /* CONTENT WRAPPER */
        .content-area {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        /* GLASS CARD (FORM) */
        .glass-card {
            background: rgba(255, 255, 255, 0.3);
            border-radius: 1rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
            backdrop-filter: blur(12px);
            padding: 2rem;
            animation: fadeIn 0.8s ease;
        }

            .glass-card h2 {
                text-align: center;
                margin-bottom: 1.5rem;
                color: var(--primary);
                font-weight: 600;
            }

        .form-group {
            margin-bottom: 1rem;
        }

        label {
            display: block;
            font-weight: 500;
            color: var(--primary);
            margin-bottom: 0.4rem;
        }

        .form-control {
            width: 100%;
            padding: 0.6rem;
            border-radius: 8px;
            border: 1px solid #94a3b8;
            background-color: rgba(255, 255, 255, 0.8);
            font-size: 1rem;
            color: #111;
        }

        .btn-submit {
            width: 100%;
            background: var(--primary);
            color: white;
            font-weight: bold;
            border: none;
            padding: 0.75rem;
            border-radius: 8px;
            transition: background 0.3s ease;
        }

            .btn-submit:hover {
                background: var(--secondary);
            }

        .success-msg {
            margin-top: 1rem;
            color: var(--white);
            text-align: center;
            font-weight: 600;
        }

        /* GRID SECTION */
        .grid-container {
            background: rgba(255, 255, 255, 0.35);
            border-radius: 1rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 1.5rem;
            backdrop-filter: blur(8px);
        }

            .grid-container h3 {
                color: var(--primary);
                text-align: center;
                margin-bottom: 1.5rem;
            }

        .gridview {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 8px;
            background: rgba(255,255,255,0.95);
        }

            .gridview th {
                background-color: var(--primary);
                color: #fff;
                text-align: left;
                padding: 10px;
            }

            .gridview td {
                padding: 10px;
                border-bottom: 1px solid #ddd;
            }

            .gridview tr:hover {
                background-color: rgba(16, 185, 129, 0.15);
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
                padding: 1rem;
            }

            .sidebar {
                width: 100%;
                position: relative;
                height: auto;
            }

            .content-area {
                width: 100%;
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
                <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" OnClick="btnLogout_Click" />
            </div>
        </header>

        <div class="dashboard-container">
            <!-- Sidebar -->
            <nav class="sidebar">
                <ul>
                    <li><a href="AddminPage.aspx"><i class="fas fa-home"></i>Dashboard</a></li>
                    <li><a href="EmployeeDetailsReport.aspx"><i class="fas fa-users"></i>Employees</a></li>
                    <li><a href="EventsPage.aspx" class="active"><i class="fas fa-calendar-check"></i>Events</a></li>
                    <li><a href="Reports.aspx"><i class="fas fa-chart-line"></i>Reports</a></li>
                    <li><a href="MsgSentRecords.aspx"><i class="fas fa-envelope"></i>Messages</a></li>
                    <li><a href="msgpage.aspx"><i class="fas fa-building"></i>Information</a></li>
                </ul>
            </nav>

            <!-- Main Content -->
            <div class="content-area">
                <!-- Event Form -->
                <div class="glass-card">
                    <h2>📅 Event Scheduler</h2>

                    <div class="form-group">
                        <label for="txtEventDate">Event Date</label>
                        <asp:TextBox ID="txtEventDate" runat="server" CssClass="form-control" TextMode="DateTime" OnTextChanged="txtEventDate_TextChanged" ></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="txtEventMsg">Event Message</label>
                        <asp:TextBox ID="txtEventMsg" runat="server" CssClass="form-control" TextMode="MultiLine" placeholder="Enter event message..."></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="txtDispatchDate">Dispatched Date</label>
                        <asp:TextBox ID="txtDispatchDate" runat="server" CssClass="form-control" TextMode="DateTime"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label for="ddlBranch">Select Branch</label>
                        <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">-- Choose Branch --</asp:ListItem>
                            <asp:ListItem>Srikakulam</asp:ListItem>
                            <asp:ListItem>Vizag</asp:ListItem>
                            <asp:ListItem>Vizianagaram</asp:ListItem>
                            <asp:ListItem>Palasa</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <asp:Button ID="btnSubmit" runat="server" Text="Submit Event" CssClass="btn-submit" OnClick="btnSubmit_Click1" />
                    <asp:Label ID="lblSuccess" runat="server" CssClass="success-msg" Text=""></asp:Label>
                </div>
                <div>
                    <asp:Label ID="lblError" runat="server" Text="" CssClass="text-success fw-semibold"></asp:Label>
                </div>

                <!-- Grid Section -->
                <div class="grid-container">
                    <h3>📋 Event List</h3>
                    <asp:GridView ID="gvevent" runat="server" CssClass="gridview" AutoGenerateColumns="false" OnRowDataBound="gvevent_RowDataBound">
                        <Columns>

                            <asp:TemplateField HeaderText="Sno">
                                <ItemTemplate>
                                    <asp:Label ID="Sno" runat="server" Text='<%# Container.DataItemIndex+1 %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="EventDate">
                                <ItemTemplate>
                                    <asp:Label ID="EventDate" runat="server" Text='<%# Bind("EventDate") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="EventMessage">
                                <ItemTemplate>
                                    <asp:Label ID="EventMessage" runat="server" Text='<%# Bind("EventMessage") %>' Font-Bold="true" ForeColor="ForestGreen"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="DispatchedDate">
                                <ItemTemplate>
                                    <asp:Label ID="DispatchedDate" runat="server" Text='<%# Bind("DispatchedDate") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Branch">
                                <ItemTemplate>
                                    <asp:Label ID="Branch" runat="server" Text='<%# Bind("Branch") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="CreatedDate">
                                <ItemTemplate>
                                    <asp:Label ID="CreatedDate" runat="server" Text='<%# Bind("CreatedDate") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <asp:Label ID="Status" runat="server" Text='<%# Bind("Status") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>

        <footer>
            © 2025 Union Bank | Designed for Admin Control | All Rights Reserved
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
    </form>
</body>
</html>




