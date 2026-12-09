package model.bo;

import model.bean.User;
import model.dao.ProfileDAO;
import model.dao.UserDAO;

// Buổi 6 - Chansina: Nghiệp vụ Tài khoản cá nhân
// Quy tắc bảo mật: LUÔN dùng username của currentUser (lấy từ session), không nhận username/roles từ form
// => người dùng chỉ sửa được chính mình và không thể tự nâng quyền Admin.
public class ProfileBO {
    private ProfileDAO profileDAO = new ProfileDAO();
    private UserDAO userDAO = new UserDAO();

    // Trả về "SUCCESS" nếu thành công, ngược lại trả về nội dung lỗi (giống quy ước của CartBO, UserBO)
    public String updateProfile(User currentUser, String fullname, String phone, String address) {
        if (currentUser == null) {
            return "Bạn cần đăng nhập để thực hiện chức năng này!";
        }
        String cleanFullname = (fullname == null) ? "" : fullname.trim();
        String cleanPhone = (phone == null) ? "" : phone.trim();
        String cleanAddress = (address == null) ? "" : address.trim();

        if (cleanFullname.isEmpty()) {
            return "Họ tên không được để trống!";
        }
        if (cleanFullname.length() > 100) {
            return "Họ tên tối đa 100 ký tự!";
        }
        if (!cleanPhone.isEmpty() && !cleanPhone.matches("^[0-9]{9,11}$")) {
            return "Số điện thoại phải gồm 9 đến 11 chữ số!";
        }
        if (cleanAddress.length() > 255) {
            return "Địa chỉ tối đa 255 ký tự!";
        }

        boolean isUpdated = profileDAO.updateProfile(currentUser.getUsername(), cleanFullname, cleanPhone, cleanAddress);
        if (isUpdated) {
            return "SUCCESS";
        }
        return "Cập nhật thông tin thất bại do lỗi kết nối CSDL. Vui lòng thử lại!";
    }

    public String changePassword(User currentUser, String oldPassword, String newPassword, String confirmPassword) {
        if (currentUser == null) {
            return "Bạn cần đăng nhập để thực hiện chức năng này!";
        }
        if (oldPassword == null || oldPassword.isEmpty()
                || newPassword == null || newPassword.isEmpty()
                || confirmPassword == null || confirmPassword.isEmpty()) {
            return "Vui lòng nhập đầy đủ mật khẩu cũ, mật khẩu mới và xác nhận mật khẩu!";
        }
        if (!profileDAO.checkPassword(currentUser.getUsername(), oldPassword)) {
            return "Mật khẩu cũ không đúng!";
        }
        if (newPassword.length() < 6) {
            return "Mật khẩu mới phải có ít nhất 6 ký tự!";
        }
        if (!newPassword.equals(confirmPassword)) {
            return "Mật khẩu xác nhận không khớp!";
        }
        if (newPassword.equals(oldPassword)) {
            return "Mật khẩu mới phải khác mật khẩu cũ!";
        }

        boolean isUpdated = profileDAO.updatePassword(currentUser.getUsername(), newPassword);
        if (isUpdated) {
            return "SUCCESS";
        }
        return "Đổi mật khẩu thất bại do lỗi kết nối CSDL. Vui lòng thử lại!";
    }

    // Lấy lại thông tin mới nhất từ CSDL để đồng bộ USER_SESSION (dòng Welcome hiện tên mới ngay)
    public User reloadUser(User currentUser) {
        if (currentUser == null) {
            return null;
        }
        return userDAO.getUserByUsername(currentUser.getUsername());
    }
}
