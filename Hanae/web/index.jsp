<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="modeli.Korisnik" %>
<%
    Korisnik ulogovani = (Korisnik) session.getAttribute("ulogovaniKorisnik");
%>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hanae Ketering</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #d43f3a; /* tamnija crvena boja koja asocira na japansku estetiku */
            --dark: #1e1e1e;
            --white: #ffffff;
            --soft-pink: #f8e1e7; /* mekana ružičasta za japanski cvet sakure */
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--soft-pink);
            color: var(--dark);
        }

        .header {
            background: rgba(255, 255, 255, 0.95);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            padding: 15px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .header-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: bold;
            text-decoration: none;
            color: var(--primary);
            font-family: 'Yu Mincho', serif; /* japanski serif font */
        }

        .logo span {
            color: var(--dark);
        }

        .nav-menu {
            display: flex;
            list-style: none;
            gap: 20px;
        }

        .nav-link {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .nav-link:hover {
            color: var(--primary);
        }

        .hero {
            height: 100vh;
            background: url('https://storage.googleapis.com/pod_public/1300/122765.jpg') center/cover no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 0 20px;
        }

        .hero-content {
            color: white;
            max-width: 700px;
            text-shadow: 1px 1px 5px rgba(0,0,0,0.7);
        }

        .hero-title {
            font-size: 3.5rem;
            margin-bottom: 20px;
            font-family: 'Yu Mincho', serif;
        }

        .hero-subtitle {
            font-size: 1.3rem;
            margin-bottom: 30px;
            font-style: italic;
            font-family: 'Segoe UI', sans-serif;
        }

        .btn {
            background: var(--primary);
            color: white;
            border: none;
            padding: 12px 24px;
            font-size: 1rem;
            border-radius: 5px;
            text-decoration: none;
            margin-right: 10px;
            font-weight: bold;
            box-shadow: 0 4px 8px rgba(212, 63, 58, 0.5);
        }

        .btn-outline {
            background: transparent;
            border: 2px solid white;
            color: white;
        }

        .section {
            padding: 100px 20px;
        }

        .container {
            max-width: 1200px;
            margin: auto;
        }

        .section-title {
            font-size: 2.5rem;
            margin-bottom: 40px;
            text-align: center;
            color: var(--primary);
            font-family: 'Yu Mincho', serif;
        }

        .about-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            align-items: center;
        }

        .about-img img {
            width: 100%;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(212, 63, 58, 0.3);
            object-fit: cover;
        }

        .about-text h3 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: var(--primary);
            font-family: 'Yu Mincho', serif;
        }

        .about-text p {
            margin-bottom: 15px;
            color: #444;
            line-height: 1.7;
            font-size: 1.1rem;
        }

        .contact-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            align-items: flex-start;
        }

        .contact-info h3 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: var(--primary);
            font-family: 'Yu Mincho', serif;
        }

        .contact-item {
            display: flex;
            align-items: flex-start;
            margin-bottom: 20px;
        }

        .contact-icon {
            font-size: 1.3rem;
            margin-right: 15px;
            color: var(--primary);
            min-width: 30px;
        }

        .contact-details h4 {
            margin: 0;
            font-size: 1.1rem;
            color: var(--dark);
            font-weight: 600;
        }

        .contact-details p {
            margin: 5px 0 0;
            color: #555;
            font-size: 1rem;
        }

        .contact-form {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(212, 63, 58, 0.2);
            color: var(--dark);
        }

        .contact-heading {
            font-size: 1.7rem;
            margin-bottom: 20px;
            font-family: 'Yu Mincho', serif;
            color: var(--primary);
        }

        .working-hours {
            margin-bottom: 20px;
        }

        .day-time {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid rgba(212, 63, 58, 0.3);
        }

        .day {
            font-weight: 700;
        }

        .time {
            color: #666;
        }

        .contact-note {
            font-size: 1rem;
            color: #777;
            font-style: italic;
        }

        footer {
            background: var(--dark);
            color: white;
            padding: 40px 20px;
            text-align: center;
            font-family: 'Yu Mincho', serif;
        }

        .footer-links {
            list-style: none;
            padding: 0;
            margin-top: 10px;
        }

        .footer-links li {
            display: inline-block;
            margin: 0 12px;
        }

        .footer-links a {
            color: white;
            text-decoration: none;
            font-weight: 600;
        }

        .footer-links a:hover {
            text-decoration: underline;
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Yu+Mincho&display=swap" rel="stylesheet">
</head>
<body>

<header class="header">
    <div class="header-container">
        <a href="index.jsp" class="logo">Hanae<span>Ketering</span></a>
        <ul class="nav-menu">
            <li><a href="#home" class="nav-link">Početna</a></li>
            <li><a href="#about" class="nav-link">O Nama</a></li>
            <li><a href="#contact" class="nav-link">Kontakt</a></li>
            <li><a href="PaketServlet" class="nav-link">Paketi</a></li>
            <li>
                <% if (ulogovani != null) { %>
                    <a href="LogoutServlet" class="nav-link">Logout (<%= ulogovani.getUsername() %>)</a>
                <% } else { %>
                    <a href="login.jsp" class="nav-link">Login</a>
                <% } %>
            </li>
        </ul>
    </div>
</header>

<section class="hero" id="home">
    <div class="hero-content">
        <h1 class="hero-title">Hanae — 高級 Japanski Ketering</h1>
        <p class="hero-subtitle">Autentični ukusi Japana, pripremljeni sa strašću i preciznošću za vaše posebne prilike</p>
        <div class="hero-buttons">
            <a href="MenuServlet" class="btn">Pogledaj Meni</a>
        </div>
    </div>
</section>

<section class="section" id="about">
    <div class="container">
        <h2 class="section-title">O Nama</h2>
        <div class="about-container">
            <div class="about-img">
                <img src="https://imgscf.slidemembers.com/docs/1/1/259/japanese_cuisine_powerpoint_presentation_258105.jpg" alt="Hanae Ketering">
            </div>
            <div class="about-text">
                <h3>Naša Priča</h3>
                <p>Hanae Ketering nastoji da približi autentične ukuse japanske kuhinje na vaš sto, koristeći pažljivo birane sastojke i tradicionalne tehnike pripreme.</p>
                <p>Naš tim je posvećen očuvanju bogate japanske gastronomske baštine, kombinujući moderni pristup i klasične ukuse.</p>
                <p>Uživajte u jedinstvenim jelima koje pripremamo sa ljubavlju i poštovanjem prema tradiciji.</p>
                <p><strong>Hanae</strong> znači "cvet trešnje" — simbol prolaznosti, lepote i novog početka u japanskoj kulturi. Naš naziv odražava posvećenost vrhunskom kvalitetu i eleganciji.</p>
                <p><strong>高級 (Kōkyū)</strong> označava luksuz i visok kvalitet, što je suština naše ponude.</p>
            </div>
        </div>
    </div>
</section>

<section class="section" id="contact">
    <div class="container">
        <h2 class="section-title">Kontaktirajte Nas</h2>
        <div class="contact-container">
            <div class="contact-info">
                <h3>Informacije</h3>
                <div class="contact-item">
                    <div class="contact-icon"><i class="fas fa-map-marker-alt"></i></div>
                    <div class="contact-details">
                        <h4>Adresa</h4>
                        <p>Bulevar Kralja Aleksandra 123, Beograd</p>
                    </div>
                </div>
                <div class="contact-item">
                    <div class="contact-icon"><i class="fas fa-phone-alt"></i></div>
                    <div class="contact-details">
                        <h4>Telefon</h4>
                        <p>+381 11 123 4567</p>
                    </div>
                </div>
                <div class="contact-item">
                    <div class="contact-icon"><i class="fas fa-envelope"></i></div>
                    <div class="contact-details">
                        <h4>Email</h4>
                        <p>info@hanaeketering.rs</p>
                    </div>
                </div>
            </div>
            <div class="contact-form">
                <h3 class="contact-heading">Radno Vreme</h3>
                <div class="working-hours">
                    <div class="day-time">
                        <span class="day">Ponedeljak - Subota:</span>
                        <span class="time">08:00 - 22:00</span>
                    </div>
                    <div class="day-time">
                        <span class="day">Nedelja:</span>
                        <span class="time">10:00 - 18:00</span>
                    </div>
                </div>
                <p class="contact-note">Kontaktirajte nas u toku radnog vremena za sve informacije ili rezervacije.</p>
            </div>
        </div>
    </div>
</section>

<footer>
    <p>&copy; 2025 Hanae Ketering. Sva prava zadržana.</p>
    <ul class="footer-links">
        <li><a href="#home">Početna</a></li>
        <li><a href="#about">O Nama</a></li>
        <li><a href="#contact">Kontakt</a></li>
        <li><a href="paket.jsp">Paketi</a></li>
    </ul>
</footer>

</body>
</html>
