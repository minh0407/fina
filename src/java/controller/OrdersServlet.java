package controller;

import dao.OrderDAO;
import model.Order;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

public class OrdersServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        User user = (User) session.getAttribute("user");

        // nếu admin thì chuyển sang trang admin
        if ("admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/orders");
            return;
        }

        OrderDAO orderDAO = new OrderDAO();

        List<Order> orders = orderDAO.getOrdersByUser(user.getId());

        request.setAttribute("orders", orders);

        // FIX: dùng đường dẫn tuyệt đối (có dấu /)
        request.getRequestDispatcher("/userOrders.jsp")
                .forward(request, response);
    }
}