package dao;

import java.sql.*;
import java.util.*;
import model.OrderDetail;

public class OrderDetailDAO extends DBContext {

    /** Thêm chi tiết đơn hàng, trả về true nếu thành công */
    public boolean insertOrderDetail(OrderDetail od) {
        String sql = "INSERT INTO OrderDetails(orderId,productId,quantity,price,discount) VALUES(?,?,?,?,?)";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, od.getOrderId());
            ps.setInt(2, od.getProductId());
            ps.setInt(3, od.getQuantity());
            ps.setDouble(4, od.getPrice());
            ps.setDouble(5, od.getDiscount());
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    /** Lấy danh sách chi tiết theo orderId */
    public List<OrderDetail> getByOrderId(int orderId) {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT * FROM OrderDetails WHERE orderId=?";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new OrderDetail(
                        rs.getInt("id"),
                        rs.getInt("orderId"),
                        rs.getInt("productId"),
                        rs.getInt("quantity"),
                        rs.getDouble("price"),
                        rs.getDouble("discount")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
