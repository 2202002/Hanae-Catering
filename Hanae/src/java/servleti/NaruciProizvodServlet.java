package servleti;

import database.DBUtil;
import modeli.Korisnik;
import modeli.Proizvod;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/NaruciProizvodServlet")
public class NaruciProizvodServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("ulogovaniKorisnik") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
        String proizvodIdStr = request.getParameter("proizvod_id");

        if (proizvodIdStr == null) {
            response.sendRedirect("MenuServlet");
            return;
        }

        try {
            int proizvodId = Integer.parseInt(proizvodIdStr);

            
            Proizvod proizvod = DBUtil.getProizvodById(proizvodId);
            if (proizvod == null) {
                request.setAttribute("poruka", "Proizvod nije pronađen.");
                request.getRequestDispatcher("potvrdaProizvoda.jsp").forward(request, response);
                return;
            }

           
            DBUtil.sacuvajNarudzbinu(korisnik.getKorisnik_id(), proizvodId);

            
            request.setAttribute("proizvod", proizvod);
            request.getRequestDispatcher("potvrdaProizvoda.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("MenuServlet");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Greška prilikom naručivanja proizvoda.");
        }
    }
}
