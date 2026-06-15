package servleti;

import database.DBUtil;
import modeli.Kategorija;
import modeli.Paket;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/DodajPaketServlet")
public class DodajPaketServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String imePaketa = request.getParameter("ime_paketa");
        String opisPaketa = request.getParameter("opis_paketa");
        String iznosStr = request.getParameter("iznos");
        String brojOsobaStr = request.getParameter("broj_osoba");
        String slikaURL = request.getParameter("slikaURL");
        String kategorijaIdStr = request.getParameter("kategorija_id");

        try {
            BigDecimal iznos = new BigDecimal(iznosStr);
            int brojOsoba = Integer.parseInt(brojOsobaStr);
            int kategorijaId = Integer.parseInt(kategorijaIdStr);

            Kategorija kategorija = new Kategorija();
            kategorija.setKategorija_id(kategorijaId);

            Paket paket = new Paket();
            paket.setIme_paketa(imePaketa);
            paket.setOpis_paketa(opisPaketa);
            paket.setIznos(iznos);
            paket.setBroj_osoba(brojOsoba);
            paket.setSlikaURL(slikaURL);
            paket.setKategorija(kategorija);

            boolean uspeh = DBUtil.insertPaket(paket);
            if (uspeh) {
                response.sendRedirect("AdminPanelServlet");
            } else {
                response.getWriter().println("Greška prilikom dodavanja paketa.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Nevalidni podaci.");
        }
    }
}
