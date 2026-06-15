package servleti;

import database.DBUtil;
import modeli.Korisnik;
import modeli.Narudzbina;
import modeli.Paket;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/NaruciPaketServlet")
public class NaruciPaketServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Korisnik ulogovani = (Korisnik) session.getAttribute("ulogovaniKorisnik");
        if (ulogovani == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            int paketId = Integer.parseInt(request.getParameter("paket_id"));

           
            List<Paket> paketi = DBUtil.getSviPaketi();
            Paket izabraniPaket = null;

            for (Paket p : paketi) {
                if (p.getPaket_id() == paketId) {
                    izabraniPaket = p;
                    break;
                }
            }

            if (izabraniPaket == null) {
                request.setAttribute("poruka", "Izabrani paket nije pronađen.");
                request.getRequestDispatcher("poruka.jsp").forward(request, response);
                return;
            }

            
            Narudzbina narudzbina = new Narudzbina();
            narudzbina.setKorisnik(ulogovani);
            narudzbina.setPaket(izabraniPaket);
            narudzbina.setTip("paket");

            boolean sacuvano = DBUtil.sacuvajNarudzbinu(narudzbina);

            if (!sacuvano) {
                request.setAttribute("poruka", "Neuspešno čuvanje narudžbine.");
                request.getRequestDispatcher("poruka.jsp").forward(request, response);
                return;
            }

           
            request.setAttribute("paket", izabraniPaket);
            request.getRequestDispatcher("potvrdaNarudzbine.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("poruka", "Greška: " + e.getMessage());
            request.getRequestDispatcher("poruka.jsp").forward(request, response);
        }
    }
}
