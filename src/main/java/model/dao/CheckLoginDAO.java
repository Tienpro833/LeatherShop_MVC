package model.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.bean.User;

public class CheckLoginDAO {
    private final String DB_URL = "jdbc:mysql://localhost:3306/leather_shop_mvc?useUnicode=true&characterEncoding=UTF-8";
    private final String DB_USER = "root";
    private final String DB_PASS = "";

    public User checkLogin(String username, String password) {
        User user = null;
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // Bước 1: Nạp JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Bước 2: Mở kết nối CSDL
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            // Bước 3: Thực thi truy vấn bằng PreparedStatement
            String sql = "SELECT username, password, fullname, phone, address, roles FROM users WHERE username = ? AND password = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password);
            rs = pstmt.executeQuery();

            // Bước 4: Đóng gói kết quả vào đối tượng Bean User
            if (rs.next()) {
                user = new User();
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setFullname(rs.getString("fullname"));
                user.setPhone(rs.getString("phone"));
                user.setAddress(rs.getString("address"));
                user.setRoles(rs.getBoolean("roles"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Bước 5: Đóng tài nguyên theo thứ tự ngược lại
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
        return user;
    }
}
