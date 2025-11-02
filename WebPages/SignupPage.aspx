<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignupPage.aspx.cs" Inherits="UnionBank_UB_.WebPages.SignupPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Union Bank | Employee Signup</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #10b981;
            --accent: #f59e0b;
            --light: #f8fafc;
            --white: #ffffff;
            --dark: #0f172a;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: var(--dark);
            padding: 2rem;
        }

        .signup-card {
            width: 100%;
            max-width: 600px;
            background: rgba(255, 255, 255, 0.25);
            backdrop-filter: blur(18px);
            border-radius: 1.2rem;
            padding: 2.5rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
            animation: fadeIn 0.9s ease;
        }

        .signup-header {
            text-align: center;
            margin-bottom: 2rem;
        }

            .signup-header i {
                color: var(--accent);
                font-size: 2.5rem;
                margin-bottom: 0.5rem;
            }

            .signup-header h1 {
                font-size: 1.8rem;
                font-weight: 700;
                color: var(--primary);
            }

            .signup-header p {
                color: #334155;
                font-size: 0.95rem;
            }

        .form-group {
            margin-bottom: 1.2rem;
        }

        label {
            font-weight: 500;
            color: var(--primary);
            margin-bottom: 0.4rem;
            display: block;
        }

        .form-control, select {
            width: 100%;
            padding: 0.7rem;
            border-radius: 0.6rem;
            border: 1px solid #cbd5e1;
            background: rgba(255, 255, 255, 0.85);
            color: #0f172a;
            font-size: 0.95rem;
            transition: all 0.25s ease;
        }

            .form-control:focus, select:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(30, 58, 138, 0.25);
                outline: none;
            }

        .form-check-inline {
            margin-right: 1rem;
            color: #111827;
        }

        .register-btn, .login-btn {
            width: 100%;
            border: none;
            padding: 0.9rem;
            border-radius: 0.6rem;
            font-weight: 600;
            font-size: 1rem;
            margin-top: 1rem;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        .register-btn {
            background: var(--primary);
            color: var(--white);
        }

            .register-btn:hover {
                background: var(--secondary);
                transform: translateY(-2px);
            }

        .login-btn {
            background: var(--accent);
            color: var(--white);
        }

            .login-btn:hover {
                background: #d97706;
                transform: translateY(-2px);
            }

        .file-upload {
            border: 1px dashed #cbd5e1;
            background: rgba(255, 255, 255, 0.7);
            border-radius: 0.6rem;
            padding: 0.7rem;
            cursor: pointer;
        }

        footer {
            text-align: center;
            color: #e2e8f0;
            font-size: 0.85rem;
            margin-top: 2rem;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 576px) {
            .signup-card {
                padding: 1.5rem;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="signup-card">
            <div class="signup-header">
                <i class="fas fa-user-plus"></i>
                <h1>Employee Registration</h1>
                <p>Create your secure access to Union Bank’s employee portal</p>
            </div>
            <div class="form-group">
                <label><i class="fas fa-user"></i>Full Name</label>
                <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
            </div>
            <div class="form-group">
                <label><i class="fas fa-phone"></i>Mobile Number</label>
                <asp:TextBox ID="txtmobileno" runat="server" CssClass="form-control" placeholder="Enter your mobile number"></asp:TextBox>
            </div>
            <div class="form-group">
                <label><i class="fas fa-briefcase"></i>Designation</label>
                <asp:DropDownList ID="ddldesignation" runat="server" CssClass="form-control">
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label><i class="fas fa-map-marker-alt"></i>Region</label>
                <asp:TextBox ID="txtregion" runat="server" CssClass="form-control" placeholder="Enter your region"></asp:TextBox>
            </div>
            <div class="form-group">
                <label><i class="fas fa-venus-mars"></i>Gender</label><br />
                <asp:RadioButton ID="rbmale" runat="server" Text="Male" GroupName="gender" CssClass="form-check-inline" />
                <asp:RadioButton ID="rbfemale" runat="server" Text="Female" GroupName="gender" CssClass="form-check-inline" />
                <asp:RadioButton ID="rbothers" runat="server" Text="Others" GroupName="gender" CssClass="form-check-inline" />
            </div>
            <div class="form-group">
                <label><i class="fas fa-building"></i>Branch</label>
                <asp:DropDownList ID="ddlbranch" runat="server" CssClass="form-control">
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label><i class="fas fa-briefcase"></i>Role</label><br />
                <asp:RadioButton ID="rbadmin" runat="server" Text="Admin" GroupName="role" CssClass="form-check-inline" />
                <asp:RadioButton ID="rbemployee" runat="server" Text="Employee" GroupName="role" CssClass="form-check-inline" />
              
            </div>
            <div class="form-group">
                <label><i class="fas fa-file-upload"></i>Upload Profile</label>
                <asp:FileUpload ID="fileUpload" runat="server" CssClass="file-upload" />
            </div>
            <asp:Button ID="btngregister" runat="server" Text="Register Now" CssClass="register-btn" OnClick="registerBtn_Click" />
            <asp:Button ID="btnLogin" runat="server" Text="Go to Login" CssClass="login-btn" OnClick="btnLogin_Click" />

            <asp:Label ID="lblmsg" runat="server" Text="" CssClass="label"></asp:Label>
        </div>
        <footer>
            © 2025 Union Bank | Empowering Employees | All Rights Reserved
        </footer>
    </form>
</body>
</html>
