package servleti;

import database.DBUtil;
import modeli.Narudzbina;
import modeli.Korisnik;
import modeli.Paket;
import modeli.Proizvod;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminPanelServlet")
public class AdminPanelServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
           
            List<Narudzbina> narudzbine = DBUtil.getSveNarudzbine();
            request.setAttribute("narudzbine", narudzbine);

            
            List<Paket> paketi = DBUtil.getSviPaketi();
            request.setAttribute("paketi", paketi);

           

            request.getRequestDispatcher("admin.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Greška pri učitavanju podataka za admin panel.");
        }
    }
}

