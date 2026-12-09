<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="includes/header.jsp" %>

<div style="max-width: 450px; margin: 30px auto; background: #fff; padding: 25px; border: 1px solid #d7ccc8; border-radius: 8px; box-shadow: 0 2px 6px rgba(0,0,0,0.08);">
    <h2 style="text-align: center; margin-bottom: 20px; color: #3e2723;">Đăng Nhập Hệ Thống</h2>

    <%
        String successMsg = (String) request.getAttribute("SUCCESS_MSG");
        if (successMsg != null) {
    %>
        <div style="background-color: #e8f5e9; color: #2e7d32; border: 1px solid #a5d6a7; padding: 10px; border-radius: 4px; margin-bottom: 15px;">
            <strong><%= successMsg %></strong>
        </div>
    <%
        }

        String errorMsg = (String) request.getAttribute("ERROR_MSG");
        String oldUsername = (String) request.getAttribute("OLD_USERNAME");
        if (errorMsg != null) {
    %>
        <div style="background-color: #ffebee; color: #c62828; border: 1px solid #ef9a9a; padding: 10px; border-radius: 4px; margin-bottom: 15px;">
            <strong><%= errorMsg %></strong><br/>
            <div style="margin-top: 6px;">
                <a href="login.jsp" style="color: #b71c1c; font-weight: bold;">Try Again</a> | 
                <a href="register.jsp" style="color: #b71c1c; font-weight: bold;">Register</a>
            </div>
        </div>
    <%
        }
    %>

    <form action="CheckLoginServlet" method="post">
        <div style="margin-bottom: 15px;">
            <label style="display: block; font-weight: 500; margin-bottom: 5px;">Tên đăng nhập (Username):</label>
            <input type="text" name="username" value="<%= oldUsername != null ? oldUsername : "" %>" required
                   style="width: 100%; padding: 9px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="margin-bottom: 20px;">
            <label style="display: block; font-weight: 500; margin-bottom: 5px;">Mật khẩu (Password):</label>
            <input type="password" name="password" required
                   style="width: 100%; padding: 9px; border: 1px solid #bcaaa4; border-radius: 4px;" />
        </div>

        <div style="display: flex; gap: 10px;">
            <input type="submit" value="Đăng nhập" class="btn" style="flex: 1; text-align: center;" />
            <input type="reset" value="Nhập lại" class="btn" style="background-color: #8d6e63;" />
        </div>
    </form>

    <p style="text-align: center; margin-top: 18px;">
        Chưa có tài khoản? <a href="register.jsp" style="color: #bf360c; font-weight: bold;">Đăng ký ngay</a>
    </p>
</div>

<%@ include file="includes/footer.jsp" %>
