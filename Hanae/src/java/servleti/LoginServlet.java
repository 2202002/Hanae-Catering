package servleti;

import database.DBUtil;
import modeli.Korisnik;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private static final String LOGIN_JSP = "login.jsp";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("ulogovaniKorisnik") != null) {
            Korisnik k = (Korisnik) session.getAttribute("ulogovaniKorisnik");
            preusmeriPoRoli(k.getRole().getNaziv_role().toLowerCase(), resp);
            return;
        }
        req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String username = req.getParameter("username");
        String sifra = req.getParameter("sifra");

        boolean errors = false;

        if (username == null || username.trim().isEmpty()) {
            req.setAttribute("greskaUsername", "Korisničko ime je obavezno.");
            errors = true;
        } else {
            req.setAttribute("usernameVrednost", username);
        }

        if (sifra == null || sifra.trim().isEmpty()) {
            req.setAttribute("greskaSifra", "Šifra je obavezna.");
            errors = true;
        }

        if (errors) {
            req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);
            return;
        }

        try {
            Korisnik k = DBUtil.getKorisnikByUsername(username);

            if (k != null) {
               
                if (sifra.equals(k.getSifra())) {  
                    HttpSession session = req.getSession(true);
                    session.setAttribute("ulogovaniKorisnik", k);
                    session.setAttribute("korisnikId", k.getKorisnik_id());

                    preusmeriPoRoli(k.getRole().getNaziv_role().toLowerCase(), resp);
                    return;
                }
            }

           
            req.setAttribute("greska", "Neispravno korisničko ime ili šifra.");
            req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);

        } catch (Exception ex) {
            ex.printStackTrace();
            req.setAttribute("greska", "Greška baze: " + ex.getMessage());
            req.getRequestDispatcher(LOGIN_JSP).forward(req, resp);
        }
    }

    private void preusmeriPoRoli(String role, HttpServletResponse resp) throws IOException {
        switch (role) {
            case "admin":
                resp.sendRedirect("AdminPanelServlet");
                break;
            case "menadzer":
                resp.sendRedirect("MenuServlet");
                break;
            case "korisnik":
            default:
                resp.sendRedirect("index.jsp");
                break;
        }
    }

    @Override
    public String getServletInfo() {
        return "Login servlet sa rolama i preusmeravanjem";
    }
}
