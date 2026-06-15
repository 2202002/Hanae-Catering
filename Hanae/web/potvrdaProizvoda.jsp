<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modeli.Proizvod" %>
<%
    Proizvod proizvod = (Proizvod) request.getAttribute("proizvod");
    if (proizvod == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <title>Potvrda Narudžbine</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background-color: var(--white);
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(212, 63, 58, 0.3);
            max-width: 600px;
            width: 90%;
            text-align: center;
            font-size: 1.1rem;
        }

        h1 {
            font-family: 'Yu Mincho', serif;
            font-weight: 700;
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 30px;
        }

        .product-image {
            max-width: 100%;
            max-height: 220px;
            margin-bottom: 25px;
            border-radius: 12px;
            object-fit: contain;
            box-shadow: 0 4px 15px rgba(212, 63, 58, 0.25);
        }

        .details p {
            margin: 15px 0;
            color: #444;
        }

        .details strong {
            color: var(--primary);
        }

        .btn-back {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 28px;
            background-color: var(--primary);
            color: var(--white);
            text-decoration: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 1rem;
            box-shadow: 0 4px 12px rgba(212, 63, 58, 0.5);
            transition: background-color 0.3s ease;
            cursor: pointer;
        }

        .btn-back:hover {
            background-color: #b32e2a;
        }

        @media (max-width: 640px) {
            .container {
                padding: 30px 25px;
            }

            h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Uspešno ste naručili proizvod!</h1>

    <% if (proizvod.getSlikaURL() != null && !proizvod.getSlikaURL().isEmpty()) { %>
        <img src="<%= proizvod.getSlikaURL() %>" alt="Slika proizvoda" class="product-image" />
    <% } %>

    <div class="details">
        <p><strong>Ime proizvoda:</strong> <%= proizvod.getIme_proizvoda() %></p>
        <p><strong>Opis:</strong> <%= proizvod.getOpis() %></p>
        <p><strong>Cena:</strong> <%= proizvod.getCena() %> RSD</p>
    </div>

    <a href="MenuServlet" class="btn-back">Nazad na meni</a>
</div>
</body>
</html>
