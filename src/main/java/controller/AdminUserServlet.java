package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.bean.User;
import model.bo.UserBO;

@WebServlet("/AdminUserServlet")
public class AdminUserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserBO userBO = new UserBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Chặn truy cập URL trực tiếp nếu chưa đăng nhập hoặc không phải Admin
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("USER_SESSION") : null;
        if (currentUser == null || !currentUser.isRoles()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        String action = request.getParameter("action");
        String targetUsername = request.getParameter("username");

        if ("toggleRole".equals(action)) {
            String result = userBO.toggleUserRole(currentUser, targetUsername);
            if ("SUCCESS".equals(result)) {
                session.setAttribute("ADMIN_USER_SUCCESS", "Đã chuyển đổi quyền tài khoản '" + targetUsername + "' thành công!");
            } else {
                session.setAttribute("ADMIN_USER_ERROR", result);
            }
            response.sendRedirect("AdminUserServlet");
            return;
        } else if ("delete".equals(action)) {
            String result = userBO.deleteUser(currentUser, targetUsername);
            if ("SUCCESS".equals(result)) {
                session.setAttribute("ADMIN_USER_SUCCESS", "Đã xóa tài khoản '" + targetUsername + "' thành công!");
            } else {
                session.setAttribute("ADMIN_USER_ERROR", result);
            }
            response.sendRedirect("AdminUserServlet");
            return;
        }

        List<User> userList = userBO.getAllUsers(currentUser);
        request.setAttribute("USER_LIST", userList);

        RequestDispatcher rd = request.getRequestDispatcher("admin_users.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("USER_SESSION") : null;
        if (currentUser == null || !currentUser.isRoles()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        String action = request.getParameter("action");
        String targetUsername = request.getParameter("username");

        if ("changeRole".equals(action)) {
            boolean newRole = Boolean.parseBoolean(request.getParameter("roles"));
            String result = userBO.changeUserRole(currentUser, targetUsername, newRole);
            if ("SUCCESS".equals(result)) {
                session.setAttribute("ADMIN_USER_SUCCESS",
                        "Đã cập nhật quyền của '" + targetUsername + "' thành " + (newRole ? "Admin" : "Users") + "!");
            } else {
                session.setAttribute("ADMIN_USER_ERROR", result);
            }
        } else if ("toggleRole".equals(action)) {
            String result = userBO.toggleUserRole(currentUser, targetUsername);
            if ("SUCCESS".equals(result)) {
                session.setAttribute("ADMIN_USER_SUCCESS", "Đã chuyển đổi quyền tài khoản '" + targetUsername + "' thành công!");
            } else {
                session.setAttribute("ADMIN_USER_ERROR", result);
            }
        } else if ("delete".equals(action)) {
            String result = userBO.deleteUser(currentUser, targetUsername);
            if ("SUCCESS".equals(result)) {
                session.setAttribute("ADMIN_USER_SUCCESS", "Đã xóa tài khoản '" + targetUsername + "' thành công!");
            } else {
                session.setAttribute("ADMIN_USER_ERROR", result);
            }
        }

        response.sendRedirect("AdminUserServlet");
    }
}
