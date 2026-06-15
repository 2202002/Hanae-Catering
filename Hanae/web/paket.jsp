<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, modeli.Paket" %>
<%@ page import="modeli.Korisnik" %>
<%
    Korisnik ulogovani = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (ulogovani == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Paket> paketi = (List<Paket>) request.getAttribute("paketi");
%>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Paketi - Hanae Ketering</title>

    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    
    <link href="https://fonts.googleapis.com/css2?family=Yu+Mincho&display=swap" rel="stylesheet" />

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

        header {
            background: rgba(255, 255, 255, 0.95);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
            padding: 15px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }

        header h1 {
            font-family: 'Yu Mincho', serif;
            color: var(--primary);
            margin: 0;
            font-size: 2rem;
        }

        .container {
            max-width: 1200px;
            margin: 120px auto 40px auto; 
            padding: 0 20px;
        }

        .btn-back {
            display: inline-block;
            background-color: var(--primary);
            color: var(--white);
            padding: 10px 25px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            box-shadow: 0 4px 8px rgba(212, 63, 58, 0.4);
            transition: background-color 0.3s ease;
            margin-bottom: 40px;
            cursor: pointer;
        }

        .btn-back:hover {
            background-color: #b32e2a;
        }

        .paketi-lista {
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            justify-content: center;
        }

        .paket {
            background-color: var(--white);
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(212, 63, 58, 0.15);
            width: 280px;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px;
            transition: transform 0.3s ease;
        }

        .paket:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 25px rgba(212, 63, 58, 0.3);
        }

        .paket img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 12px;
            margin-bottom: 15px;
            box-shadow: 0 4px 10px rgba(212, 63, 58, 0.2);
        }

        .paket h2 {
            font-family: 'Yu Mincho', serif;
            color: var(--primary);
            margin: 0 0 10px;
            font-size: 1.6rem;
            text-align: center;
        }

        .paket p {
            margin: 5px 0;
            text-align: center;
            color: #444;
        }

        .paket strong {
            font-weight: 600;
            color: var(--dark);
        }

        .btn-naruci {
            margin-top: 20px;
            background-color: var(--primary);
            color: var(--white);
            padding: 10px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: bold;
            transition: background-color 0.3s ease;
            box-shadow: 0 4px 10px rgba(212, 63, 58, 0.5);
        }

        .btn-naruci:hover {
            background-color: #b32e2a;
        }

        
        .no-paketi-msg {
            text-align: center;
            color: var(--primary);
            font-size: 1.3rem;
            margin-top: 60px;
            font-family: 'Yu Mincho', serif;
        }

       
        @media (max-width: 600px) {
            .paketi-lista {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>
</head>
<body>

<header>
    <h1>Hanae Ketering - Paketi</h1>
</header>

<div class="container">
    <a href="index.jsp" class="btn-back"><i class="fas fa-arrow-left"></i> Nazad na Početnu</a>

    <% if (paketi != null && !paketi.isEmpty()) { %>
        <div class="paketi-lista">
            <% for (Paket p : paketi) { %>
                <div class="paket">
                    <img src="<%= p.getSlikaURL() != null ? p.getSlikaURL() : "images/default-paket.jpg" %>" alt="<%= p.getIme_paketa() %>" />
                    <h2><%= p.getIme_paketa() %></h2>
                    <p><strong>Kategorija:</strong> <%= p.getKategorija().getIme_kategorije() %></p>
                    <p><strong>Opis:</strong> <%= p.getOpis_paketa() %></p>
                    <p><strong>Za osoba:</strong> <%= p.getBroj_osoba() %></p>
                    <p><strong>Cena:</strong> <%= p.getIznos() %> RSD</p>
                    <form method="post" action="NaruciPaketServlet">
                        <input type="hidden" name="paket_id" value="<%= p.getPaket_id() %>" />
                        <button type="submit" class="btn-naruci">Naruči</button>
                    </form>
                </div>
            <% } %>
        </div>
    <% } else { %>
        <p class="no-paketi-msg">Nema dostupnih paketa.</p>
    <% } %>
</div>

</body>
</html>
