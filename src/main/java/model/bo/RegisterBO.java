package model.bo;

import model.bean.User;
import model.dao.RegisterDAO;

public class RegisterBO {
    private RegisterDAO registerDAO = new RegisterDAO();

    public String registerUser(String username, String password, String confirmPassword,
                               String fullname, String phone, String address) {
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            fullname == null || fullname.trim().isEmpty()) {
            return "Vui lòng nhập đầy đủ Tên đăng nhập, Mật khẩu và Họ tên!";
        }

        if (!password.equals(confirmPassword)) {
            return "Mật khẩu xác nhận không khớp!";
        }

        String cleanUsername = username.trim();
        if (registerDAO.isUsernameExist(cleanUsername)) {
            return "Tên đăng nhập '" + cleanUsername + "' đã tồn tại! Vui lòng chọn tên khác.";
        }

        String cleanPhone = (phone == null) ? "" : phone.trim();
        String cleanAddress = (address == null) ? "" : address.trim();

        User newUser = new User(cleanUsername, password.trim(), fullname.trim(), cleanPhone, cleanAddress, false);
        boolean isInserted = registerDAO.insertUser(newUser);

        if (isInserted) {
            return "SUCCESS";
        } else {
            return "Đăng ký thất bại do lỗi kết nối CSDL. Vui lòng thử lại!";
        }
    }
}
