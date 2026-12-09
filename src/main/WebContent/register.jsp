<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="includes/header.jsp" %>

<div style="max-width: 520px; margin: 25px auto; background: #fff; padding: 25px; border: 1px solid #d7ccc8; border-radius: 8px; box-shadow: 0 2px 6px rgba(0,0,0,0.08);">
    <h2 style="text-align: center; margin-bottom: 20px; color: #3e2723;">Đăng Ký Tài Khoản Khách Hàng</h2>

    <%
        String errorMsg = (String) request.getAttribute("ERROR_MSG");
        String oldUsername = (String) request.getAttribute("OLD_USERNAME");
        String oldFullname = (String) request.getAttribute("OLD_FULLNAME");
        String oldPhone = (String) request.getAttribute("OLD_PHONE");
        String oldAddress = (String) request.getAttribute("OLD_ADDRESS");
        if (errorMsg != null) {
    %>
        <div style="background-color: #ffebee; color: #c62828; border: 1px solid #ef9a9a; padding: 10px; border-radius: 4px; margin-bottom: 15px;">
            <strong><%= errorMsg %></strong>
        </div>
    <%
        }
    %>

    <form action="RegisterServlet" method="post">
        <div style="margin-bottom: 12px;">
            <label style="display: block; font-weight: 500; margin-bottom: 4px;">Tên đăng nhập (Username) *:</label>
            <input type="text" name="username" value="<%= oldUsername != null ? oldUsername : "" %>" required
                   style="width: 100%; padding: 8px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="margin-bottom: 12px;">
            <label style="display: block; font-weight: 500; margin-bottom: 4px;">Mật khẩu (Password) *:</label>
            <input type="password" name="password" required
                   style="width: 100%; padding: 8px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="margin-bottom: 12px;">
            <label style="display: block; font-weight: 500; margin-bottom: 4px;">Xác nhận mật khẩu *:</label>
            <input type="password" name="confirmPassword" required
                   style="width: 100%; padding: 8px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="margin-bottom: 12px;">
            <label style="display: block; font-weight: 500; margin-bottom: 4px;">Họ và tên (Fullname) *:</label>
            <input type="text" name="fullname" value="<%= oldFullname != null ? oldFullname : "" %>" required
                   style="width: 100%; padding: 8px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="margin-bottom: 12px;">
            <label style="display: block; font-weight: 500; margin-bottom: 4px;">Số điện thoại:</label>
            <input type="text" name="phone" value="<%= oldPhone != null ? oldPhone : "" %>"
                   style="width: 100%; padding: 8px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="margin-bottom: 18px;">
            <label style="display: block; font-weight: 500; margin-bottom: 4px;">Địa chỉ giao hàng:</label>
            <input type="text" name="address" value="<%= oldAddress != null ? oldAddress : "" %>"
                   style="width: 100%; padding: 8px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="display: flex; gap: 10px;">
            <input type="submit" value="Đăng ký tài khoản" class="btn" style="flex: 1; text-align: center;" />
            <input type="reset" value="Nhập lại" class="btn" style="background-color: #8d6e63;" />
        </div>
    </form>

    <p style="text-align: center; margin-top: 15px;">
        Đã có tài khoản? <a href="login.jsp" style="color: #bf360c; font-weight: bold;">Quay lại Đăng nhập</a>
    </p>
</div>

<%@ include file="includes/footer.jsp" %>
