<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="msgpage.aspx.cs" Inherits="UnionBank_UB_.WebPages.msgpage" %>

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

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: var(--dark);
            min-height: 100vh;
            margin: 0;
            display: flex;
            flex-direction: column;
        }


        header {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(12px);
            color: var(--white);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }

        .logo {
            font-size: 1.6rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

            .logo i {
                color: var(--accent);
            }

        .header-right .btn-profile, .header-right .btn-logout {
            background: var(--accent);
            color: var(--white);
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

            .header-right .btn-logout:hover {
                background: #d97706;
            }


        .dashboard-container {
            display: flex;
            gap: 1.5rem;
            padding: 2rem;
            flex: 1;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
        }


        .sidebar {
            width: 250px;
            flex-shrink: 0;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(12px);
            border-radius: 1rem;
            padding: 1rem;
            color: var(--dark);
            height: calc(100vh - 140px);
            overflow-y: auto;
            position: sticky;
            top: 90px;
        }

            .sidebar ul {
                list-style: none;
                padding: 0;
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
                transition: 0.3s;
            }

                .sidebar a:hover, .sidebar a.active {
                    background: var(--primary);
                    color: var(--white);
                }


        .content-area {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }


        .glass-card {
            background: rgba(255, 255, 255, 0.3);
            border-radius: 1rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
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

        .filter-row {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .filter-group {
            flex: 1 1 300px;
        }

        .form-control, .htxtbox {
            width: 100%;
            padding: 0.7rem;
            border-radius: 8px;
            border: 1px solid #94a3b8;
            background-color: rgba(255, 255, 255, 0.9);
            font-size: 1rem;
        }

        .htxtbox {
            height: 100px;
            resize: none;
        }

        .btnsubmit {
            background-color: var(--primary);
            border: none;
            color: white;
            padding: 0.7rem 1.5rem;
            border-radius: 8px;
            font-weight: 600;
            transition: background 0.3s;
        }

            .btnsubmit:hover {
                background-color: var(--secondary);
            }

        .btn-filter {
            background-color: transparent;
            border: none;
            color: var(--accent);
            font-weight: 500;
        }


        .table {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 0.75rem;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

            .table th {
                background: var(--primary);
                color: white;
                text-align: left;
                padding: 0.9rem;
            }

            .table td {
                padding: 0.9rem;
            }

            .table tr:hover {
                background: rgba(16,185,129,0.1);
            }

        .txtbox {
            width: 60%;
            border-radius: 6px;
            border: 1px solid #ccc;
            padding: 5px;
            resize: none;
        }


        footer {
            text-align: center;
            padding: 1rem;
            color: #e2e8f0;
            font-size: 0.9rem;
            background: rgba(255,255,255,0.1);
            margin-top: auto;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(10px);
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
                    <li><a href="AddminPage.aspx"><i class="fas fa-home"></i>Dashboard</a></li>
                    <li><a href="EmployeeDetailsReport.aspx"><i class="fas fa-users"></i>Employees</a></li>
                    <li><a href="EventsPage.aspx"><i class="fas fa-calendar-check"></i>Events</a></li>
                    <li><a href="Reports.aspx"><i class="fas fa-chart-line"></i>Reports</a></li>
                    <li><a href="MsgSentRecords.aspx"><i class="fas fa-envelope"></i>Messages</a></li>
                    <li><a href="msgpage.aspx" class="active"><i class="fas fa-building"></i>Information</a></li>
                </ul>
            </nav>
            <div class="content-area">
                <div class="glass-card">
                    <h2><i class="fas fa-paper-plane"></i>Send Message</h2>
                    <div class="filter-row">
                        <div class="filter-group">
                            <label>Message Type</label>
                            <asp:DropDownList ID="ddlmessage" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlmessage_SelectedIndexChanged">
                                <asp:ListItem Value="0">Single</asp:ListItem>
                                <asp:ListItem Value="1">Bulk</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="filter-group">
                            <asp:Label ID="lbldepartment" runat="server" Text="Department"></asp:Label>
                            <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlDepartment_SelectedIndexChanged" AutoPostBack="true">
                            </asp:DropDownList>
                        </div>
                        <div class="filter-group">
                            <asp:Label ID="lblbranches" runat="server" Text="Branch"></asp:Label>
                            <asp:DropDownList ID="ddlbranches" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlbranches_SelectedIndexChanged" AutoPostBack="true">
                            </asp:DropDownList>
                        </div>
                        <div class="filter-group">
                            <asp:Label ID="lblfromnum" runat="server" Text="From Number"></asp:Label>
                            <asp:DropDownList ID="ddlfromnumber" runat="server" CssClass="form-control">
                                <asp:ListItem Value="0">Select Number</asp:ListItem>
                                <asp:ListItem Value="1">321654987 </asp:ListItem>
                                <asp:ListItem Value="2">789451252 </asp:ListItem>
                                <asp:ListItem Value="3">778899665 </asp:ListItem>
                                <asp:ListItem Value="4">332255688 </asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="filter-group">
                            <asp:Label ID="lblmessage" runat="server" Text="Write Message"></asp:Label>
                            <asp:TextBox ID="txtmsgs" runat="server" CssClass="htxtbox" placeholder="Enter your message..." TextMode="MultiLine"></asp:TextBox>
                        </div>
                    </div>
                    <div class="text-center mt-3">
                        <asp:Button ID="btnsubmit" runat="server" Text="Submit" CssClass="btnsubmit" OnClick="btnsubmit_Click" />
                        &nbsp;&nbsp;
                        <asp:LinkButton ID="btnclose" runat="server" CssClass="btn-filter" OnClick="btnclose_Click">
                            <i class="fas fa-times"></i> Close
                        </asp:LinkButton>
                    </div>
                </div>
                <div class="glass-card">
                    <h2><i class="fas fa-users"></i>Employee List</h2>
                    <asp:GridView ID="gvemployee" runat="server" CssClass="table" AutoGenerateColumns="false"
                        OnRowCommand="gvemployee_RowCommand" OnRowEditing="gvemployee_RowEditing">
                        <Columns>
                            <asp:TemplateField>
                                <HeaderTemplate>
                                    <asp:CheckBox ID="select" runat="server" Text="Select All" OnCheckedChanged="select_CheckedChanged" AutoPostBack="true" />
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <asp:CheckBox ID="chbox" runat="server" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Employee ID">
                                <ItemTemplate>
                                    <asp:Label ID="EmployeeId" runat="server" Text='<%# Bind("EmployeeId") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Name">
                                <ItemTemplate>
                                    <asp:Label ID="name" runat="server" Text='<%# Bind("Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Mobile">
                                <ItemTemplate>
                                    <asp:Label ID="MobileNumber" runat="server" Text='<%# Bind("MobileNumber") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Designation">
                                <ItemTemplate>
                                    <asp:Label ID="Designation" runat="server" Text='<%# Bind("Designation") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Branch">
                                <ItemTemplate>
                                    <asp:Label ID="Branch" runat="server" Text='<%# Bind("Branch") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtmsg" TextMode="MultiLine" runat="server" CssClass="txtbox" placeholder="Enter message..."></asp:TextBox>
                                    <asp:Button ID="btnsend" runat="server" Text="Send" CssClass="btnsubmit mt-1" CommandName="Submit" CommandArgument='<%# Bind("EmployeeId") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
                <div style="text-align: center;">
                    <asp:Label ID="lblmsg" runat="server" Text="" CssClass="lblmsg"></asp:Label>
                </div>
            </div>
        </div>
        <footer>
            © 2025 Union Bank | Designed for Admin Control | All Rights Reserved
        </footer>
        <div class="modal fade" id="adminModal" tabindex="-1" aria-labelledby="adminModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content shadow-lg border-0 rounded-4">
                    <div class="modal-header text-white rounded-top-4" style="background-color: darkblue">
                        <h5 class="modal-title d-flex align-items-center" id="adminModalLabel">
                            <i class="fas fa-user-tie me-2"></i>Admin Profile
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body p-4">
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

