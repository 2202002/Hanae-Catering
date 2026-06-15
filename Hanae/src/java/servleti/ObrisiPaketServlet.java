package servleti;

import database.DBUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ObrisiPaketServlet")
public class ObrisiPaketServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String paketIdStr = request.getParameter("paket_id");

        try {
            int paketId = Integer.parseInt(paketIdStr);
            boolean uspeh = DBUtil.deletePaket(paketId);
            if (uspeh) {
                response.sendRedirect("AdminPanelServlet");
            } else {
                response.getWriter().println("Greška prilikom brisanja paketa.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Nevalidni podaci.");
        }
    }
}
