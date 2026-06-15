<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modeli.*" %>

<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8" />
    <title>Admin panel - Hanae Ketering</title>
    <style>
        :root {
            --primary: #d43f3a;
            --primary-dark: #b32e2a;
            --dark: #1e1e1e;
            --white: #ffffff;
            --soft-pink: #f8e1e7;
            --shadow: rgba(212, 63, 58, 0.15);
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--soft-pink);
            color: var(--dark);
            margin: 0;
            padding: 40px 20px;
        }

        h1, h2 {
            font-family: 'Yu Mincho', serif;
            color: var(--primary);
            margin-bottom: 20px;
        }

        a.logout {
            display: inline-block;
            margin-bottom: 40px;
            font-weight: bold;
            color: var(--primary);
            text-decoration: none;
            border: 2px solid var(--primary);
            padding: 6px 14px;
            border-radius: 5px;
            transition: background-color 0.3s ease, color 0.3s ease;
        }
        a.logout:hover {
            background-color: var(--primary);
            color: var(--white);
        }

        table {
            border-collapse: collapse;
            width: 100%;
            margin-bottom: 50px;
            box-shadow: 0 4px 12px var(--shadow);
            border-radius: 10px;
            overflow: hidden;
            background: var(--white);
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background-color: var(--primary);
            color: var(--white);
            font-weight: 600;
            font-size: 1rem;
        }

        tbody tr:hover {
            background-color: #ffe5e1;
            transition: background-color 0.3s ease;
        }

        img {
            max-width: 100px;
            border-radius: 8px;
            box-shadow: 0 2px 8px var(--shadow);
        }

        form {
            margin: 0;
        }

        button {
            background-color: var(--primary);
            color: var(--white);
            border: none;
            padding: 8px 15px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            font-size: 0.9rem;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: var(--primary-dark);
        }

       
        form[action="DodajPaketServlet"] {
            background: var(--white);
            padding: 25px;
            max-width: 600px;
            border-radius: 12px;
            box-shadow: 0 6px 20px var(--shadow);
            margin-bottom: 60px;
        }

        form[action="DodajPaketServlet"] input,
        form[action="DodajPaketServlet"] select {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 1rem;
            box-sizing: border-box;
            font-family: inherit;
        }

        form[action="DodajPaketServlet"] button {
            width: 100%;
            padding: 12px;
            font-size: 1.1rem;
            font-weight: bold;
            box-shadow: 0 4px 10px rgba(212,63,58,0.4);
        }

        
        @media (max-width: 700px) {
            body {
                padding: 20px 10px;
            }
            form[action="DodajPaketServlet"] {
                max-width: 100%;
            }
        }
    </style>
</head>
<body>

    <h1>Admin panel</h1>
    <a href="LogoutServlet" class="logout">Odjavi se</a>

    <h2>Narudžbine korisnika</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Korisnik</th>
                <th>Tip</th>
                <th>Proizvod / Paket</th>
                <th>Datum</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Narudzbina> narudzbine = (List<Narudzbina>) request.getAttribute("narudzbine");
                if (narudzbine != null) {
                    for (Narudzbina n : narudzbine) {
            %>
            <tr>
                <td><%= n.getNarudzbina_id() %></td>
                <td><%= n.getKorisnik().getUsername() %></td>
                <td><%= n.getTip() %></td>
                <td>
                    <% if ("proizvod".equalsIgnoreCase(n.getTip()) && n.getProizvod() != null) { %>
                        <%= n.getProizvod().getIme_proizvoda() %>
                    <% } else if ("paket".equalsIgnoreCase(n.getTip()) && n.getPaket() != null) { %>
                        <%= n.getPaket().getIme_paketa() %>
                    <% } else { %>
                        N/A
                    <% } %>
                </td>
                <td><%= n.getDatum() %></td>
            </tr>
            <%      }
                } else { %>
            <tr><td colspan="5" style="text-align:center;">Nema narudžbina.</td></tr>
            <% } %>
        </tbody>
    </table>

    <h2>Dodaj novi paket</h2>
    <form action="DodajPaketServlet" method="post">
        <input type="text" name="ime_paketa" placeholder="Ime paketa" required />
        <input type="text" name="opis_paketa" placeholder="Opis paketa" required />
        <input type="number" step="0.01" name="iznos" placeholder="Cena paketa (RSD)" required />
        <input type="number" name="broj_osoba" placeholder="Broj osoba" required />
        <input type="text" name="slikaURL" placeholder="URL slike (opciono)" />
        <select name="kategorija_id" required>
          
            <option value="1">Doručak</option>
            <option value="2">Ručak</option>
            <option value="3">Vegetarijanska jela</option>
            <option value="4">Dezerti</option>
        </select>
        <button type="submit">Dodaj paket</button>
    </form>

    <h2>Lista paketa</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Ime paketa</th>
                <th>Kategorija</th>
                <th>Opis</th>
                <th>Cena (RSD)</th>
                <th>Broj osoba</th>
                <th>Slika</th>
                <th>Akcija</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Paket> paketi = (List<Paket>) request.getAttribute("paketi");
                if (paketi != null) {
                    for (Paket p : paketi) {
            %>
            <tr>
                <td><%= p.getPaket_id() %></td>
                <td><%= p.getIme_paketa() %></td>
                <td><%= p.getKategorija().getIme_kategorije() %></td>
                <td><%= p.getOpis_paketa() %></td>
                <td><%= p.getIznos() %></td>
                <td><%= p.getBroj_osoba() %></td>
                <td><img src="<%= p.getSlikaURL() != null ? p.getSlikaURL() : "images/default-paket.jpg" %>" alt="Slika" /></td>
                <td>
                    <form action="ObrisiPaketServlet" method="post" onsubmit="return confirm('Da li ste sigurni da želite da obrišete paket?');">
                        <input type="hidden" name="paket_id" value="<%= p.getPaket_id() %>" />
                        <button type="submit">Obriši</button>
                    </form>
                </td>
            </tr>
            <%      }
                } else { %>
            <tr><td colspan="8" style="text-align:center;">Nema paketa.</td></tr>
            <% } %>
        </tbody>
    </table>

</body>
</html>
