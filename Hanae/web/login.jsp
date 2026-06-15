<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <title>Prijava | Hanae Ketering</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Yu+Mincho&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #d43f3a; /* tamnija japanska crvena */
            --dark: #1e1e1e;
            --soft-pink: #f8e1e7;
            --white: #ffffff;
        }

        body {
            margin: 0;
            padding: 0;
            background-color: var(--soft-pink);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: var(--dark);
        }

        .login-wrapper {
            max-width: 400px;
            margin: 7rem auto;
            background: var(--white);
            padding: 3rem 2.5rem;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(212, 63, 58, 0.25);
            font-family: 'Yu Mincho', serif;
        }

        .login-wrapper h2 {
            text-align: center;
            color: var(--primary);
            font-size: 2.5rem;
            margin-bottom: 2.5rem;
            font-family: 'Yu Mincho', serif;
            text-shadow: 1px 1px 3px rgba(212, 63, 58, 0.6);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.6rem;
            font-weight: 700;
            color: var(--primary);
            font-size: 1.1rem;
        }

        .form-group input {
            width: 100%;
            padding: 0.85rem;
            border: 2px solid #d43f3a;
            border-radius: 8px;
            font-size: 1.1rem;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            transition: border-color 0.3s ease;
        }

        .form-group input:focus {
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

        .login-wrapper button {
            width: 100%;
            background: var(--primary);
            color: var(--white);
            border: none;
            padding: 1rem 0;
            font-weight: bold;
            border-radius: 10px;
            margin-top: 1.8rem;
            cursor: pointer;
            font-size: 1.2rem;
            box-shadow: 0 6px 12px rgba(212, 63, 58, 0.5);
            transition: background 0.3s ease;
            font-family: 'Yu Mincho', serif;
        }

        .login-wrapper button:hover {
            background: #b6332e;
        }

        .register-link {
            text-align: center;
            margin-top: 1.8rem;
            font-family: 'Segoe UI', sans-serif;
            font-size: 1rem;
            color: var(--dark);
        }

        .register-link a {
            color: var(--primary);
            font-weight: 700;
            text-decoration: none;
            transition: text-decoration 0.3s ease;
        }

        .register-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="login-wrapper">
        <h2>Prijava korisnika</h2>

        <% if (request.getAttribute("greska") != null) { %>
            <p class="error-msg" style="text-align:center;"><%= request.getAttribute("greska") %></p>
        <% } %>

        <form method="post" action="LoginServlet">
            <div class="form-group">
                <label for="username">Korisničko ime</label>
                <input type="text" name="username" id="username"
                       value="<%= request.getAttribute("usernameVrednost") != null ? request.getAttribute("usernameVrednost") : "" %>">
                <div class="error-msg"><%= request.getAttribute("greskaUsername") != null ? request.getAttribute("greskaUsername") : "" %></div>
            </div>

            <div class="form-group">
                <label for="sifra">Lozinka</label>
                <input type="password" name="sifra" id="sifra">
                <div class="error-msg"><%= request.getAttribute("greskaSifra") != null ? request.getAttribute("greskaSifra") : "" %></div>
            </div>

            <button type="submit">Prijavi se</button>
        </form>

        <div class="register-link">
            <p>Nemate nalog? <a href="registracija.jsp">Registrujte se</a></p>
        </div>
    </div>

</body>
</html>
