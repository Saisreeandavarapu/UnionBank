<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm.aspx.cs" Inherits="UnionBank_UB_.WebForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Union Bank | Empowering Your Future</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

    <!-- AOS Animation Library -->
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet" />

    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #10b981;
            --accent: #f59e0b;
            --light: #f8fafc;
            --white: #ffffff;
            --dark: #0f172a;
            --glass: rgba(255, 255, 255, 0.15);
            --shadow-lg: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light);
            color: var(--dark);
            overflow-x: hidden;
        }

        /* HEADER */
        header {
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        nav {
            max-width: 1200px;
            margin: auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary);
            text-decoration: none;
        }

        .nav-links {
            list-style: none;
            display: flex;
            gap: 1.8rem;
        }

        .nav-links a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s;
        }

        .nav-links a:hover {
            color: var(--secondary);
        }

        .cta {
            background: var(--primary);
            color: white;
            padding: 0.6rem 1.2rem;
            border-radius: 0.5rem;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
        }

        .cta:hover {
            background: var(--secondary);
        }

        /* HERO SECTION */
        .hero {
            background: linear-gradient(rgba(30,58,138,0.8), rgba(16,185,129,0.8)), url('https://images.unsplash.com/photo-1581090700227-1e37b190418e?auto=format&fit=crop&w=1500&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 0 2rem;
        }

        .hero-content h1 {
            font-size: 3rem;
            margin-bottom: 1rem;
            animation: fadeInDown 1s ease;
        }

        .hero-content p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            opacity: 0.9;
        }

        .hero-btn {
            background: var(--accent);
            color: var(--dark);
            padding: 1rem 2rem;
            border: none;
            border-radius: 0.5rem;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
        }

        .hero-btn:hover {
            background: #d97706;
            transform: translateY(-2px);
        }

        /* SERVICES */
        section {
            padding: 5rem 2rem;
            max-width: 1200px;
            margin: auto;
        }

        .section-title {
            text-align: center;
            color: var(--primary);
            font-size: 2.5rem;
            margin-bottom: 3rem;
        }

        .service-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
        }

        .service-card {
            background: var(--glass);
            backdrop-filter: blur(12px);
            padding: 2rem;
            border-radius: 1rem;
            text-align: center;
            box-shadow: var(--shadow-lg);
            transition: 0.3s;
        }

        .service-card:hover {
            transform: translateY(-8px);
        }

        .service-card i {
            font-size: 2.5rem;
            color: var(--secondary);
            margin-bottom: 1rem;
        }

        .service-card h3 {
            color: var(--primary);
            margin-bottom: 1rem;
        }

        /* ABOUT */
        .about {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2.5rem;
            align-items: center;
        }

        .about img {
            width: 100%;
            border-radius: 1rem;
            box-shadow: var(--shadow-lg);
        }

        .about p {
            font-size: 1.05rem;
            line-height: 1.8;
            margin-bottom: 1rem;
        }

        /* TESTIMONIALS */
        .testimonials {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            text-align: center;
            padding: 5rem 2rem;
        }

        .testimonial-cards {
            display: flex;
            flex-wrap: wrap;
            gap: 2rem;
            justify-content: center;
        }

        .testimonial {
            background: rgba(255,255,255,0.15);
            border-radius: 1rem;
            padding: 2rem;
            max-width: 320px;
        }

        .testimonial i {
            color: var(--accent);
            margin-bottom: 1rem;
            font-size: 2rem;
        }

        /* CONTACT */
        .contact {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2.5rem;
            background: var(--white);
            padding: 5rem 2rem;
            border-radius: 1rem;
        }

        .contact form {
            display: flex;
            flex-direction: column;
            gap: 1.2rem;
        }

        .contact input, .contact textarea {
            padding: 0.75rem;
            border-radius: 0.5rem;
            border: 1px solid #cbd5e1;
            font-size: 1rem;
        }

        .contact button {
            background: var(--secondary);
            color: white;
            padding: 0.8rem;
            border: none;
            border-radius: 0.5rem;
            font-size: 1rem;
            cursor: pointer;
        }

        .contact button:hover {
            background: #059669;
        }

        /* FOOTER */
        footer {
            background: var(--primary);
            color: white;
            text-align: center;
            padding: 2rem;
        }

        footer a {
            color: var(--accent);
            text-decoration: none;
        }

        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @media (max-width: 768px) {
            .about, .contact {
                grid-template-columns: 1fr;
            }

            .hero-content h1 {
                font-size: 2.2rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <nav>
                <a href="#" class="logo">UnionBank</a>
                <ul class="nav-links">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#services">Services</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#contact">Contact</a></li>
                </ul>
                <a href="WebPages/LoginPage.aspx" class="cta">Login</a>
            </nav>
        </header>

        <!-- HERO -->
        <section id="home" class="hero">
            <div class="hero-content" data-aos="fade-up">
                <h1>Empowering Your Financial Future</h1>
                <p>Trusted by millions. Union Bank delivers innovation, security, and service excellence since 1950.</p>
                <a href="#services" class="hero-btn">Explore Our Services</a>
            </div>
        </section>

        <!-- SERVICES -->
        <section id="services" data-aos="fade-up">
            <h2 class="section-title">Our Services</h2>
            <div class="service-grid">
                <div class="service-card"><i class="fas fa-piggy-bank"></i><h3>Savings</h3><p>Secure your tomorrow with high-interest savings plans.</p></div>
                <div class="service-card"><i class="fas fa-hand-holding-usd"></i><h3>Loans</h3><p>Quick and flexible financing options for every need.</p></div>
                <div class="service-card"><i class="fas fa-mobile-alt"></i><h3>Digital Banking</h3><p>Manage finances anytime with our secure app.</p></div>
                <div class="service-card"><i class="fas fa-chart-line"></i><h3>Investments</h3><p>Grow wealth confidently with expert guidance.</p></div>
            </div>
        </section>

        <!-- ABOUT -->
        <section id="about" data-aos="fade-right">
            <h2 class="section-title">About Us</h2>
            <div class="about">
                <div>
                    <p>Since 1950, Union Bank has been the cornerstone of financial progress — offering secure, innovative, and customer-centric banking solutions.</p>
                    <p>With 200+ branches and cutting-edge digital tools, we empower individuals and businesses to achieve financial success.</p>
                    <a href="#contact" class="cta">Contact Us</a>
                </div>
                <img src="https://images.unsplash.com/photo-1573164713988-8665fc963095?auto=format&fit=crop&w=800&q=80" alt="Union Bank Office" />
            </div>
        </section>

        <!-- TESTIMONIALS -->
        <section class="testimonials" data-aos="fade-up">
            <h2 class="section-title" style="color:white;">What Our Customers Say</h2>
            <div class="testimonial-cards">
                <div class="testimonial"><i class="fas fa-quote-left"></i><p>“Union Bank helped my business grow faster than ever. Their support team is incredible!”</p><strong>- Rajesh K.</strong></div>
                <div class="testimonial"><i class="fas fa-quote-left"></i><p>“Best digital banking experience! Smooth, safe, and super intuitive.”</p><strong>- Sneha M.</strong></div>
                <div class="testimonial"><i class="fas fa-quote-left"></i><p>“Their loan process is quick and transparent. Highly recommended!”</p><strong>- Arjun P.</strong></div>
            </div>
        </section>

        <!-- CONTACT -->
        <section id="contact" data-aos="fade-up">
            <h2 class="section-title">Get in Touch</h2>
            <div class="contact">
                <div>
                    <h3>Visit Our Branch</h3>
                    <p><i class="fas fa-map-marker-alt"></i> 123 Financial Avenue, Mumbai</p>
                    <p><i class="fas fa-phone"></i> +91 98765 43210</p>
                    <p><i class="fas fa-envelope"></i> support@unionbank.com</p>
                </div>
                <div>
                    <input type="text" placeholder="Your Name"  />
                    <input type="email" placeholder="Your Email"  />
                    <textarea rows="4" placeholder="Your Message"></textarea>
                    <button type="submit">Send Message</button>
                </div>
            </div>
        </section>

        <footer>
            <p>&copy; 2025 Union Bank. All rights reserved. | <a href="#">Privacy Policy</a></p>
        </footer>
    </form>

    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script>AOS.init({ duration: 1000, once: true });</script>
</body>
</html>
