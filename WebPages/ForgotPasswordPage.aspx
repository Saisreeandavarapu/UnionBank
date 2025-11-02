<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPasswordPage.aspx.cs" Inherits="UnionBank_UB_.WebPages.ForgotPasswordPage" %>

<!DOCTYPE html>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Union Bank | Forgot Password</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #10b981;
            --accent: #f59e0b;
            --light: #f8fafc;
            --white: #ffffff;
            --dark: #0f172a;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: var(--dark);
        }

        .forgot-card {
            background: rgba(255, 255, 255, 0.25);
            backdrop-filter: blur(16px);
            padding: 2.5rem;
            border-radius: 1rem;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.25);
            text-align: center;
            animation: fadeIn 0.8s ease;
        }

        .forgot-card i {
            color: var(--accent);
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }

        .forgot-card h2 {
            font-size: 1.6rem;
            color: var(--primary);
            font-weight: 700;
            margin-bottom: 1rem;
        }

        .forgot-card p {
            color: #334155;
            font-size: 0.95rem;
            margin-bottom: 1.5rem;
        }

        .form-control {
            width: 100%;
            padding: 0.75rem;
            border-radius: 0.5rem;
            border: 1px solid #cbd5e1;
            background: rgba(255,255,255,0.9);
            font-size: 0.95rem;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(30, 58, 138, 0.25);
            outline: none;
        }

        .reset-btn, .back-btn {
            width: 100%;
            border: none;
            padding: 0.8rem;
            border-radius: 0.6rem;
            font-weight: 600;
            font-size: 1rem;
            margin-top: 1rem;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        .reset-btn {
            background: var(--primary);
            color: var(--white);
        }

        .reset-btn:hover {
            background: var(--secondary);
            transform: translateY(-2px);
        }

        .back-btn {
            background: var(--accent);
            color: var(--white);
        }

        .back-btn:hover {
            background: #d97706;
            transform: translateY(-2px);
        }

        .success-message {
            color: #15803d;
            background: rgba(34,197,94,0.1);
            border-left: 4px solid #16a34a;
            padding: 0.6rem;
            border-radius: 0.5rem;
            margin-top: 1rem;
            display: none;
        }

        footer {
            text-align: center;
            color: #e2e8f0;
            font-size: 0.85rem;
            margin-top: 2rem;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="forgot-card">
            <i class="fas fa-unlock-alt"></i>
            <h2>Forgot Password?</h2>
            <p>Enter your registered email or username to reset your password.</p>

            <div class="form-group mb-3">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email or username"></asp:TextBox>
            </div>

            <asp:Button ID="btnReset" runat="server" Text="Send Reset Link" CssClass="reset-btn" OnClick="btnReset_Click" />
            <asp:Button ID="btnBack" runat="server" Text="Back to Login" CssClass="back-btn" OnClick="btnBack_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="success-message" Text=""></asp:Label>
        </div>

        <footer>
            © 2025 Union Bank | Password Recovery Portal | All Rights Reserved
        </footer>
    </form>
</body>
</html>


