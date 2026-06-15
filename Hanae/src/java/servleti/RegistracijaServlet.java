package servleti;

import database.DBUtil;
import modeli.Korisnik;
import modeli.Role;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "RegistracijaServlet", urlPatterns = {"/RegistracijaServlet"})
public class RegistracijaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String ime = req.getParameter("ime");
        String prezime = req.getParameter("prezime");
        String email = req.getParameter("email");
        String username = req.getParameter("username");
        String sifra = req.getParameter("sifra");

        boolean errors = false;

        if (ime == null || ime.trim().isEmpty()) {
            req.setAttribute("greskaIme", "Ime je obavezno.");
            errors = true;
        }
        if (prezime == null || prezime.trim().isEmpty()) {
            req.setAttribute("greskaPrezime", "Prezime je obavezno.");
            errors = true;
        }
        if (email == null || email.trim().isEmpty()) {
            req.setAttribute("greskaEmail", "Email je obavezan.");
            errors = true;
        }
        if (username == null || username.trim().isEmpty()) {
            req.setAttribute("greskaUsername", "Korisničko ime je obavezno.");
            errors = true;
        }
        if (sifra == null || sifra.trim().isEmpty()) {
            req.setAttribute("greskaSifra", "Lozinka je obavezna.");
            errors = true;
        }

        if (errors) {
            req.getRequestDispatcher("registracija.jsp").forward(req, resp);
            return;
        }

        try {
            
            if (DBUtil.getKorisnikByUsername(username) != null) {
                req.setAttribute("greska", "Korisničko ime je zauzeto, izaberite drugo.");
                req.getRequestDispatcher("registracija.jsp").forward(req, resp);
                return;
            }

            
            Korisnik noviKorisnik = new Korisnik();
            noviKorisnik.setIme(ime);
            noviKorisnik.setPrezime(prezime);
            noviKorisnik.setEmail(email);
            noviKorisnik.setUsername(username);
            noviKorisnik.setSifra(sifra);

            
            Role role = new Role();
            role.setRole_id(1); 
            role.setNaziv_role("korisnik");
            noviKorisnik.setRole(role);

           
            boolean uspeh = DBUtil.insertKorisnik(noviKorisnik);

            if (uspeh) {
                
                resp.sendRedirect("login.jsp?poruka=Uspešno ste se registrovali, prijavite se.");
            } else {
                req.setAttribute("greska", "Došlo je do greške prilikom registracije. Pokušajte ponovo.");
                req.getRequestDispatcher("registracija.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("greska", "Greška baze: " + e.getMessage());
            req.getRequestDispatcher("registracija.jsp").forward(req, resp);
        }
    }
}
