<%@ page import="java.util.*, modeli.Kategorija, modeli.Proizvod, modeli.Korisnik" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Korisnik ulogovani = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (ulogovani == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    int roleId = ulogovani.getRole().getRole_id();
%>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Hanae Ketering - Meni</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Yu+Mincho&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #d43f3a;
            --dark: #1e1e1e;
            --white: #ffffff;
            --soft-pink: #f8e1e7;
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
            font-family: 'Yu Mincho', serif;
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

        .content-container {
            max-width: 1200px;
            margin: 100px auto 60px;
            padding: 0 20px;
        }

        h1 {
            text-align: center;
            color: var(--dark);
            margin-bottom: 40px;
            font-family: 'Yu Mincho', serif;
        }

        .kategorija {
            margin-bottom: 50px;
        }

        .kategorija h2 {
            color: var(--primary);
            border-bottom: 2px solid var(--primary);
            padding-bottom: 8px;
            margin-bottom: 20px;
            font-family: 'Yu Mincho', serif;
        }

        .proizvodi-lista {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: start;
        }

        .proizvod {
            background: white;
            border-radius: 10px;
            box-shadow: 0 3px 6px rgba(0,0,0,0.1);
            width: 220px;
            padding: 15px;
            display: flex;
            flex-direction: column;
            align-items: center;
            transition: transform 0.2s ease-in-out;
        }

        .proizvod:hover {
            transform: scale(1.05);
        }

        .proizvod img {
            width: 200px;
            height: 150px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 12px;
        }

        .proizvod h3 {
            margin: 0 0 8px 0;
            color: var(--dark);
            text-align: center;
            font-family: 'Yu Mincho', serif;
        }

        .proizvod p.opis {
            font-size: 0.9rem;
            color: #555;
            text-align: center;
            margin: 0 0 10px 0;
            min-height: 48px;
        }

        .proizvod p.cena {
            font-weight: bold;
            color: var(--primary);
            font-size: 1.1rem;
            margin: 0 0 10px 0;
            width: 100%;
            text-align: center;
        }

        form.update-cena {
            display: flex;
            justify-content: center;
            gap: 5px;
        }

        form.update-cena input[type="number"] {
            width: 70px;
            padding: 4px 6px;
            font-size: 1rem;
        }

        form.update-cena button {
            background: var(--primary);
            border: none;
            color: white;
            padding: 5px 10px;
            cursor: pointer;
            border-radius: 5px;
            font-weight: bold;
        }

        form.update-cena button:hover {
            background: #b5312d;
        }

        form.naruci-forma {
            margin-top: 10px;
            text-align: center;
        }

        form.naruci-forma button {
            background: var(--primary);
            border: none;
            color: white;
            padding: 8px 16px;
            cursor: pointer;
            border-radius: 6px;
            font-size: 1rem;
            transition: background-color 0.3s ease;
        }

        form.naruci-forma button:hover {
            background: #b5312d;
        }

        footer {
            background: var(--dark);
            color: var(--white);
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
            margin: 0 10px;
        }

        .footer-links a {
            color: var(--white);
            text-decoration: none;
            font-weight: 600;
        }

        .footer-links a:hover {
            text-decoration: underline;
        }

        @media (max-width: 600px) {
            .proizvodi-lista {
                justify-content: center;
            }
            .proizvod {
                width: 90%;
            }
        }
    </style>
</head>
<body>

<header class="header">
    <div class="header-container">
        <a href="index.jsp" class="logo">Hanae<span>Ketering</span></a>
        <ul class="nav-menu">
            <% if (roleId == 2) { %>
                <li>
                    <a href="LogoutServlet" class="nav-link" style="color: var(--primary); font-weight: bold;">
                        Logout (<%= ulogovani.getUsername() %>)
                    </a>
                </li>
            <% } else { %>
                <li><a href="index.jsp#home" class="nav-link">Početna</a></li>
                <li><a href="index.jsp#about" class="nav-link">O Nama</a></li>
                <li><a href="index.jsp#contact" class="nav-link">Kontakt</a></li>
                <li><a href="LogoutServlet" class="nav-link" style="color: var(--primary); font-weight: bold;">
                        Logout (<%= ulogovani.getUsername() %>)
                    </a>
                </li>
            <% } %>
        </ul>
    </div>
</header>

<div class="content-container">
    <h1>Naš Meni</h1>
    <%
        List<Kategorija> kategorije = (List<Kategorija>) request.getAttribute("kategorije");
        Map<Integer, List<Proizvod>> proizvodiPoKategoriji =
                (Map<Integer, List<Proizvod>>) request.getAttribute("proizvodiPoKategoriji");

        if (kategorije != null && proizvodiPoKategoriji != null) {
            for (Kategorija kat : kategorije) {
    %>
    <section class="kategorija">
        <h2><%= kat.getIme_kategorije() %></h2>
        <div class="proizvodi-lista">
            <%
                List<Proizvod> proizvodi = proizvodiPoKategoriji.get(kat.getKategorija_id());
                if (proizvodi != null) {
                    for (Proizvod p : proizvodi) {
            %>
            <article class="proizvod">
                <img src="<%= p.getSlikaURL() %>" alt="<%= p.getIme_proizvoda() %>" />
                <h3><%= p.getIme_proizvoda() %></h3>
                <p class="opis"><%= p.getOpis() %></p>
                <p class="cena">
                    <%= p.getCena() %> RSD
                    <% if (roleId == 2) { %>
                        <form class="update-cena" method="post" action="MenuServlet">
                            <input type="hidden" name="proizvodId" value="<%= p.getProizvod_id() %>" />
                            <input type="number" step="0.01" min="0" name="novaCena" value="<%= p.getCena() %>" required />
                            <button type="submit" title="Promeni cenu"><i class="fa fa-floppy-disk"></i></button>
                        </form>
                    <% } %>
                </p>
                <% if (roleId != 2) { %>
                    <form class="naruci-forma" method="post" action="NaruciProizvodServlet">
                        <input type="hidden" name="proizvod_id" value="<%= p.getProizvod_id() %>" />
                        <button type="submit">Naruči</button>
                    </form>
                <% } %>
            </article>
            <%
                    }
                }
            %>
        </div>
    </section>
    <%
            }
        } else {
    %>
    <p style="color:red; text-align:center;">Nema dostupnih podataka. Pristupite stranici putem <a href="MenuServlet">MenuServleta</a>.</p>
    <%
        }
    %>
</div>

<footer>
    <p>&copy; 2025 Hanae Ketering. Sva prava zadržana.</p>
    <ul class="footer-links">
        <li><a href="index.jsp#home">Početna</a></li>
        <li><a href="index.jsp#about">O Nama</a></li>
        <li><a href="index.jsp#contact">Kontakt</a></li>
        <li><a href="LogoutServlet">Logout</a></li>
    </ul>
</footer>

</body>
</html>
