package model.bo;

import java.util.ArrayList;
import java.util.List;
import model.bean.User;
import model.dao.UserDAO;

public class UserBO {
    private UserDAO userDAO = new UserDAO();

    public List<User> getAllUsers(User currentUser) {
        if (currentUser == null || !currentUser.isRoles()) {
            return new ArrayList<>();
        }
        return userDAO.getAllUsers();
    }

    public String changeUserRole(User currentUser, String targetUsername, boolean newRole) {
        if (currentUser == null || !currentUser.isRoles()) {
            return "Truy cập bị từ chối! Chỉ Admin mới có quyền phân quyền người dùng.";
        }
        if (targetUsername == null || targetUsername.trim().isEmpty()) {
            return "Tên tài khoản không hợp lệ!";
        }

        String cleanTarget = targetUsername.trim();
        // Chặn tuyệt đối không cho phép Admin tự hạ quyền chính tài khoản đang đăng nhập
        if (currentUser.getUsername().equalsIgnoreCase(cleanTarget) && !newRole) {
            return "Không thể tự hạ quyền tài khoản Admin đang đăng nhập ('" + cleanTarget + "') để tránh khóa mất quyền quản trị hệ thống!";
        }

        User targetUser = userDAO.getUserByUsername(cleanTarget);
        if (targetUser == null) {
            return "Không tìm thấy tài khoản '" + cleanTarget + "'!";
        }

        boolean isUpdated = userDAO.updateUserRole(cleanTarget, newRole);
        if (isUpdated) {
            return "SUCCESS";
        }
        return "Cập nhật quyền cho tài khoản '" + cleanTarget + "' thất bại!";
    }

    public String toggleUserRole(User currentUser, String targetUsername) {
        if (currentUser == null || !currentUser.isRoles()) {
            return "Truy cập bị từ chối! Chỉ Admin mới có quyền phân quyền người dùng.";
        }
        if (targetUsername == null || targetUsername.trim().isEmpty()) {
            return "Tên tài khoản không hợp lệ!";
        }

        String cleanTarget = targetUsername.trim();
        if (currentUser.getUsername().equalsIgnoreCase(cleanTarget)) {
            return "Không thể tự hạ quyền tài khoản Admin đang đăng nhập ('" + cleanTarget + "') để tránh khóa mất quyền quản trị hệ thống!";
        }

        User targetUser = userDAO.getUserByUsername(cleanTarget);
        if (targetUser == null) {
            return "Không tìm thấy tài khoản '" + cleanTarget + "'!";
        }

        boolean nextRole = !targetUser.isRoles();
        return changeUserRole(currentUser, cleanTarget, nextRole);
    }

    public String deleteUser(User currentUser, String targetUsername) {
        if (currentUser == null || !currentUser.isRoles()) {
            return "Truy cập bị từ chối! Chỉ Admin mới có quyền xóa người dùng.";
        }
        if (targetUsername == null || targetUsername.trim().isEmpty()) {
            return "Tên tài khoản cần xóa không hợp lệ!";
        }

        String cleanTarget = targetUsername.trim();
        // Chặn tuyệt đối không cho phép Admin tự xóa chính tài khoản đang đăng nhập
        if (currentUser.getUsername().equalsIgnoreCase(cleanTarget)) {
            return "Không thể tự xóa tài khoản Admin đang đăng nhập ('" + cleanTarget + "')!";
        }

        if (userDAO.hasUserOrders(cleanTarget)) {
            return "Không thể xóa tài khoản '" + cleanTarget + "' vì người dùng này đã có lịch sử đơn hàng trong hệ thống!";
        }

        boolean isDeleted = userDAO.deleteUser(cleanTarget);
        if (isDeleted) {
            return "SUCCESS";
        }
        return "Xóa tài khoản '" + cleanTarget + "' thất bại (tài khoản không tồn tại hoặc đang bị ràng buộc dữ liệu)!";
    }
}
