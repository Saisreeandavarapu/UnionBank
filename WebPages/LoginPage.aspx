<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="UnionBank_UB_.WebPages.LoginPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Union Bank | Employee Login</title>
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
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: var(--dark);
        }

        /* LOGIN CARD */
        .login-card {
            width: 100%;
            max-width: 420px;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(16px);
            border-radius: 1rem;
            padding: 2.5rem;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
        }

        .login-card i {
            margin-bottom: 1rem;
        }

        .login-card h1 {
            color: var(--primary);
            font-size: 1.8rem;
            margin-bottom: 0.5rem;
            font-weight: 700;
        }

        .login-card p {
            color: #334155;
            margin-bottom: 1.5rem;
            font-size: 0.95rem;
        }

        .form-group {
            text-align: left;
            margin-bottom: 1.2rem;
        }

        label {
            font-weight: 500;
            color: var(--primary);
            display: block;
            margin-bottom: 0.3rem;
        }

        .form-control {
            width: 100%;
            padding: 0.6rem 0.8rem;
            border-radius: 0.5rem;
            border: 1px solid #cbd5e1;
            background: rgba(255, 255, 255, 0.85);
            color: #0f172a;
            font-size: 0.95rem;
            transition: box-shadow 0.2s ease, border-color 0.2s ease;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 2px rgba(30, 58, 138, 0.3);
            outline: none;
        }

        /* Buttons */
        .login-btn,
        .signup-btn {
            width: 100%;
            border: none;
            padding: 0.8rem;
            border-radius: 0.5rem;
            font-weight: 600;
            font-size: 1rem;
            margin-top: 0.6rem;
            transition: all 0.3s ease;
        }

        .login-btn {
            background: var(--primary);
            color: white;
        }

        .login-btn:hover {
            background: var(--secondary);
        }

        .signup-btn {
            background: transparent;
            color: var(--primary);
            border: 2px solid var(--primary);
        }

        .signup-btn:hover {
            background: var(--primary);
            color: white;
        }

        .error-message {
            background: rgba(239, 68, 68, 0.1);
            border-left: 4px solid #ef4444;
            color: #b91c1c;
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            margin-bottom: 1rem;
            display: none;
            text-align: left;
            font-size: 0.9rem;
        }

        .forgot-password {
            display: inline-block;
            margin-top: 1rem;
            color: var(--accent);
            text-decoration: none;
            font-weight: 500;
            background-color:transparent;
            border:none;
        }

        .forgot-password:hover {
            text-decoration: underline;
        }

        footer {
            margin-top: 2rem;
            color: #e2e8f0;
            font-size: 0.85rem;
            text-align: center;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 2rem 1.5rem;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <i class="fas fa-user-shield fa-3x" style="color: var(--accent);"></i>
            <h1>Employee Login</h1>
            <p>Secure access to your Union Bank dashboard</p>

            <!-- Error Message -->
            <div id="errorMessage" class="error-message">
                <i class="fas fa-exclamation-triangle"></i> Invalid username or password.
            </div>

            <!-- Username -->
            <div class="form-group">
                <label for="txtusername">Username or Email</label>
                <asp:TextBox ID="txtusername" runat="server" CssClass="form-control" placeholder="Enter your username or email"></asp:TextBox>
            </div>

            <!-- Password -->
            <div class="form-group">
                <label for="txtpassword">Password</label>
                <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password"></asp:TextBox>
            </div>

            <div class="form-check text-start mb-3">
                <asp:CheckBox ID="remember" runat="server" CssClass="form-check-input" />
                <label class="form-check-label" for="remember">Remember Me</label>
            </div>

            <!-- Buttons -->
            <asp:Button ID="submit" runat="server" Text="Sign In" CssClass="login-btn" OnClick="submit_Click" />

            <!-- Signup Button -->
            <asp:Button ID="signupBtn" runat="server" Text="Create New Account" CssClass="signup-btn" PostBackUrl="~/WebPages/SignupPage.aspx" />

            <asp:Button ID="btnforgotpassword" runat="server" Text="Forgot Password?" class="forgot-password" OnClick="btnforgotpassword_Click" />
           
            <asp:Label ID="lblmsg" runat="server" Text="" CssClass="lbl"></asp:Label>
        </div>

        <footer>
            © 2025 Union Bank | Designed for Admin Access | All Rights Reserved
        </footer>
    </form>
</body>
</html>
