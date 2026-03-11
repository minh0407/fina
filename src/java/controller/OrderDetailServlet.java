package controller;

import dao.OrderDAO;
import dao.OrderDetailDAO;
import dao.ProductDAO;
import model.Order;
import model.OrderDetail;
import model.Product;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class OrderDetailServlet extends HttpServlet {

    @Override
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
            response.sendRedirect(request.getContextPath() + "/admin/orderDetail?id=" + request.getParameter("id"));
            return;
        }

        try {
            int orderId = Integer.parseInt(request.getParameter("id"));

            OrderDAO orderDAO = new OrderDAO();
            Order order = orderDAO.getById(orderId);

            // Kiểm tra đơn hàng có tồn tại và thuộc về user
            if (order == null || order.getUserId() != user.getId()) {
                response.sendRedirect(request.getContextPath() + "/orders");
                return;
            }

            // Lấy danh sách chi tiết đơn hàng
            OrderDetailDAO detailDAO = new OrderDetailDAO();
            List<OrderDetail> orderDetails = detailDAO.getByOrderId(orderId);

            // Lấy thông tin sản phẩm cho mỗi chi tiết
            ProductDAO productDAO = new ProductDAO();
            List<Product> products = new ArrayList<>();
            for (OrderDetail detail : orderDetails) {
                Product product = productDAO.getById(detail.getProductId());
                if (product != null) {
                    products.add(product);
                }
            }

            request.setAttribute("order", order);
            request.setAttribute("orderDetails", orderDetails);
            request.setAttribute("products", products);

            request.getRequestDispatcher("/orderDetail.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/orders");
        }
    }
}