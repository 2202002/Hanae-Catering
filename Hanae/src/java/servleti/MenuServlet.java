package servleti;

import database.DBUtil;
import modeli.Kategorija;
import modeli.Proizvod;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.*;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {

    private List<Kategorija> kategorije = Arrays.asList(
            new Kategorija(1, "Sushi"),
            new Kategorija(2, "Ramen"),
            new Kategorija(3, "Tempure"),
            new Kategorija(4, "Dezerti")
    );

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Map<Integer, List<Proizvod>> proizvodiPoKategoriji = new HashMap<>();

        try {
            for (Kategorija k : kategorije) {
                proizvodiPoKategoriji.put(k.getKategorija_id(), DBUtil.getProizvodiByKategorija(k.getKategorija_id()));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("kategorije", kategorije);
        request.setAttribute("proizvodiPoKategoriji", proizvodiPoKategoriji);

        
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("ulogovaniKorisnik") != null) {
            int roleId = ((modeli.Korisnik) session.getAttribute("ulogovaniKorisnik")).getRole().getRole_id();
            request.setAttribute("roleId", roleId);
        }

        request.getRequestDispatcher("menu.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String proizvodIdStr = request.getParameter("proizvodId");
        String novaCenaStr = request.getParameter("novaCena");

        if (proizvodIdStr != null && novaCenaStr != null) {
            try {
                int proizvodId = Integer.parseInt(proizvodIdStr);
                BigDecimal novaCena = new BigDecimal(novaCenaStr);

                boolean uspesno = DBUtil.updateCenaProizvoda(proizvodId, novaCena);
                if (!uspesno) {
                    System.out.println("Nije uspelo ažuriranje cene za proizvod: " + proizvodId);
                }

            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        response.sendRedirect("MenuServlet");
    }
}
