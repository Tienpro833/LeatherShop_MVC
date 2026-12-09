package controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.bean.User;
import model.bo.ProfileBO;

// Buổi 6 - Chansina: Trang Tài khoản cá nhân (xem/sửa thông tin, đổi mật khẩu)
@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProfileBO profileBO = new ProfileBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Chặn truy cập URL trực tiếp nếu chưa đăng nhập
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("USER_SESSION") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("USER_SESSION") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        User currentUser = (User) session.getAttribute("USER_SESSION");

        String action = request.getParameter("action");
        String result;
        String successText;

        if ("changePassword".equals(action)) {
            result = profileBO.changePassword(currentUser,
                    request.getParameter("oldPassword"),
                    request.getParameter("newPassword"),
                    request.getParameter("confirmPassword"));
            successText = "Đổi mật khẩu thành công!";
        } else {
            result = profileBO.updateProfile(currentUser,
                    request.getParameter("fullname"),
                    request.getParameter("phone"),
                    request.getParameter("address"));
            successText = "Cập nhật thông tin cá nhân thành công!";
        }

        if ("SUCCESS".equals(result)) {
            // Đồng bộ lại USER_SESSION để header hiển thị tên mới ngay lập tức
            User freshUser = profileBO.reloadUser(currentUser);
            if (freshUser != null) {
                session.setAttribute("USER_SESSION", freshUser);
            }
            request.setAttribute("PROFILE_SUCCESS", successText);
        } else {
            request.setAttribute("PROFILE_ERROR", result);
            // Giữ lại nội dung người dùng vừa nhập khi bị lỗi
            if (!"changePassword".equals(action)) {
                request.setAttribute("OLD_FULLNAME", request.getParameter("fullname"));
                request.setAttribute("OLD_PHONE", request.getParameter("phone"));
                request.setAttribute("OLD_ADDRESS", request.getParameter("address"));
            }
        }

        RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
        rd.forward(request, response);
    }
}
