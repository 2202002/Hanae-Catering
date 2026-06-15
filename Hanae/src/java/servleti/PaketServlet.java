package servleti;

import database.DBUtil;
import modeli.Paket;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/PaketServlet")
public class PaketServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<Paket> paketi = DBUtil.getSviPaketi();
            request.setAttribute("paketi", paketi);
            request.getRequestDispatcher("paket.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Greška pri učitavanju paketa.");
        }
    }
}
