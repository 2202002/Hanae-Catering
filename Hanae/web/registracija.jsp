<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <title>Registracija | Hanae Ketering</title>
    <link href="https://fonts.googleapis.com/css2?family=Yu+Mincho&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #d43f3a; 
            --dark: #1e1e1e;
            --soft-pink: #f8e1e7;
            --white: #ffffff;
        }
        body {
            background-color: var(--soft-pink);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            color: var(--dark);
        }
        .form-container {
            max-width: 450px;
            background: var(--white);
            margin: 5rem auto;
            padding: 3rem 2.5rem;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(212, 63, 58, 0.25);
            font-family: 'Yu Mincho', serif;
        }
        h2 {
            text-align: center;
            color: var(--primary);
            font-size: 2.5rem;
            margin-bottom: 2.5rem;
            text-shadow: 1px 1px 3px rgba(212, 63, 58, 0.6);
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        label {
            display: block;
            font-weight: 700;
            margin-bottom: 0.6rem;
            color: var(--primary);
            font-size: 1.1rem;
        }
        input {
            width: 100%;
            padding: 0.85rem;
            border: 2px solid #d43f3a;
            border-radius: 8px;
            font-size: 1.1rem;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            transition: border-color 0.3s ease;
        }
        input:focus {
            border-color: #ff6f61;
            outline: none;
            box-shadow: 0 0 8px rgba(212, 63, 58, 0.5);
        }
        .error-msg {
            color: #d93025;
            font-size: 0.9rem;
            margin-top: 0.4rem;
            font-family: 'Segoe UI', sans-serif;
        }
        button {
            width: 100%;
            padding: 1rem 0;
            background: var(--primary);
            color: var(--white);
            border: none;
            font-weight: bold;
            border-radius: 10px;
            cursor: pointer;
            font-size: 1.2rem;
            box-shadow: 0 6px 12px rgba(212, 63, 58, 0.5);
            transition: background 0.3s ease;
            font-family: 'Yu Mincho', serif;
        }
        button:hover {
            background: #b6332e;
        }
        .back-link {
            text-align: center;
            margin-top: 1.8rem;
            font-family: 'Segoe UI', sans-serif;
            font-size: 1rem;
            color: var(--dark);
        }
        .back-link a {
            color: var(--primary);
            font-weight: 700;
            text-decoration: none;
            transition: text-decoration 0.3s ease;
        }
        .back-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>Registracija korisnika</h2>

    <% if (request.getAttribute("greska") != null) { %>
        <p class="error-msg" style="text-align:center;"><%= request.getAttribute("greska") %></p>
    <% } %>

    <form method="post" action="RegistracijaServlet">
        <div class="form-group">
            <label for="ime">Ime</label>
            <input type="text" name="ime" id="ime" required>
        </div>
        <div class="form-group">
            <label for="prezime">Prezime</label>
            <input type="text" name="prezime" id="prezime" required>
        </div>
        <div class="form-group">
            <label for="email">Email adresa</label>
            <input type="email" name="email" id="email" required>
        </div>
        <div class="form-group">
            <label for="username">Korisničko ime</label>
            <input type="text" name="username" id="username" required>
        </div>
        <div class="form-group">
            <label for="sifra">Lozinka</label>
            <input type="password" name="sifra" id="sifra" required>
        </div>

        <button type="submit">Registruj se</button>
    </form>

    <div class="back-link">
        <p>Već imate nalog? <a href="login.jsp">Prijavite se</a></p>
    </div>
</div>
</body>
</html>
