package model.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import model.bean.CartItem;
import model.bean.Order;
import model.bean.OrderDetail;

public class OrderDAO {
    private final String DB_URL = "jdbc:mysql://localhost:3306/leather_shop_mvc?useUnicode=true&characterEncoding=UTF-8";
    private final String DB_USER = "root";
    private final String DB_PASS = "";

    public boolean createOrder(Order order, Map<Integer, CartItem> cart) {
        boolean isSuccess = false;
        Connection conn = null;
        PreparedStatement pstmtOrder = null;
        PreparedStatement pstmtDetail = null;
        PreparedStatement pstmtStock = null;
        ResultSet rsKeys = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            conn.setAutoCommit(false); 

            // 1. Lưu thông tin chung vào bảng orders
            String sqlOrder = "INSERT INTO orders (username, total_amount, shipping_address, status) VALUES (?, ?, ?, ?)";
            pstmtOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            pstmtOrder.setString(1, order.getUsername());
            pstmtOrder.setDouble(2, order.getTotalAmount());
            pstmtOrder.setString(3, order.getShippingAddress());
            pstmtOrder.setString(4, "Chờ xác nhận");
            pstmtOrder.executeUpdate();

            rsKeys = pstmtOrder.getGeneratedKeys();
            int generatedOrderId = 0;
            if (rsKeys.next()) {
                generatedOrderId = rsKeys.getInt(1);
            } else {
                throw new Exception("Không lấy được mã đơn hàng vừa tạo!");
            }

            String sqlDetail = "INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?)";
            String sqlStock = "UPDATE products SET stock = stock - ? WHERE product_id = ? AND stock >= ?";
            pstmtDetail = conn.prepareStatement(sqlDetail);
            pstmtStock = conn.prepareStatement(sqlStock);

            for (CartItem item : cart.values()) {
                int pid = item.getProduct().getProductId();
                int qty = item.getQuantity();
                double price = item.getProduct().getPrice();

                pstmtStock.setInt(1, qty);
                pstmtStock.setInt(2, pid);
                pstmtStock.setInt(3, qty);
                int updatedStock = pstmtStock.executeUpdate();
                if (updatedStock == 0) {
                    throw new Exception("Sản phẩm '" + item.getProduct().getProductName() + "' không đủ tồn kho!");
                }

                // Thêm vào order_details
                pstmtDetail.setInt(1, generatedOrderId);
                pstmtDetail.setInt(2, pid);
                pstmtDetail.setInt(3, qty);
                pstmtDetail.setDouble(4, price);
                pstmtDetail.executeUpdate();
            }

            conn.commit(); // Xác nhận lưu toàn bộ xuống CSDL
            isSuccess = true;
        } catch (Exception e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback(); // Hoàn tác nếu có lỗi
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        } finally {
            try { if (rsKeys != null) rsKeys.close(); } catch (Exception e) {}
            try { if (pstmtStock != null) pstmtStock.close(); } catch (Exception e) {}
            try { if (pstmtDetail != null) pstmtDetail.close(); } catch (Exception e) {}
            try { if (pstmtOrder != null) pstmtOrder.close(); } catch (Exception e) {}
            try { if (conn != null) { conn.setAutoCommit(true); conn.close(); } } catch (Exception e) {}
        }
        return isSuccess;
    }

    public List<Order> getOrdersByUsername(String username) {
        List<Order> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String sql = "SELECT order_id, username, order_date, total_amount, shipping_address, status " +
                         "FROM orders WHERE username = ? ORDER BY order_date DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setUsername(rs.getString("username"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setShippingAddress(rs.getString("shipping_address"));
                o.setStatus(rs.getString("status"));
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
        return list;
    }

    public List<OrderDetail> getOrderDetailsByOrderId(int orderId) {
        List<OrderDetail> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String sql = "SELECT od.detail_id, od.order_id, od.product_id, p.product_name, od.quantity, od.unit_price " +
                         "FROM order_details od LEFT JOIN products p ON od.product_id = p.product_id " +
                         "WHERE od.order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, orderId);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                OrderDetail d = new OrderDetail();
                d.setDetailId(rs.getInt("detail_id"));
                d.setOrderId(rs.getInt("order_id"));
                d.setProductId(rs.getInt("product_id"));
                d.setProductName(rs.getString("product_name"));
                d.setQuantity(rs.getInt("quantity"));
                d.setUnitPrice(rs.getDouble("unit_price"));
                list.add(d);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
        return list;
    }

    // Buổi 10 - Phần A1: Lấy toàn bộ đơn hàng của tất cả khách hàng cho Admin
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String sql = "SELECT order_id, username, order_date, total_amount, shipping_address, status " +
                         "FROM orders ORDER BY order_date DESC, order_id DESC";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setOrderId(rs.getInt("order_id"));
                o.setUsername(rs.getString("username"));
                o.setOrderDate(rs.getTimestamp("order_date"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setShippingAddress(rs.getString("shipping_address"));
                o.setStatus(rs.getString("status"));
                list.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
        return list;
    }

    // Buổi 10 - Phần A1: Cập nhật trạng thái đơn hàng
    public boolean updateOrderStatus(int orderId, String status) {
        boolean result = false;
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, status);
            pstmt.setInt(2, orderId);

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                result = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
        return result;
    }
}
