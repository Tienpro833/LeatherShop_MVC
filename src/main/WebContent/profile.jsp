<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="includes/header.jsp" %>
<%
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String successMsg = (String) request.getAttribute("PROFILE_SUCCESS");
    String errorMsg = (String) request.getAttribute("PROFILE_ERROR");

    // Nếu vừa nhập sai thì hiện lại dữ liệu đã nhập, ngược lại hiện dữ liệu hiện tại
    String fullnameValue = (request.getAttribute("OLD_FULLNAME") != null)
            ? (String) request.getAttribute("OLD_FULLNAME") : currentUser.getFullname();
    String phoneValue = (request.getAttribute("OLD_PHONE") != null)
            ? (String) request.getAttribute("OLD_PHONE")
            : (currentUser.getPhone() != null ? currentUser.getPhone() : "");
    String addressValue = (request.getAttribute("OLD_ADDRESS") != null)
            ? (String) request.getAttribute("OLD_ADDRESS")
            : (currentUser.getAddress() != null ? currentUser.getAddress() : "");
%>

<h2 style="color: #3e2723; margin-bottom: 15px;">Tài Khoản Cá Nhân</h2>

<% if (successMsg != null) { %>
    <div class="msg-success"><%= hdrEscape(successMsg) %></div>
<% } %>
<% if (errorMsg != null) { %>
    <div class="msg-error"><%= hdrEscape(errorMsg) %></div>
<% } %>

<div class="profile-grid">
    <div class="card">
        <h3>Thông tin cá nhân</h3>
        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="updateInfo">
            <div class="form-group">
                <label>Tên đăng nhập</label>
                <input type="text" value="<%= hdrEscape(currentUser.getUsername()) %>" readonly>
            </div>
            <div class="form-group">
                <label>Quyền hạn</label>
                <input type="text" value="<%= currentUser.isRoles() ? "Admin" : "Users" %>" readonly>
            </div>
            <div class="form-group">
                <label>Họ và tên</label>
                <input type="text" name="fullname" value="<%= hdrEscape(fullnameValue) %>" required maxlength="100">
            </div>
            <div class="form-group">
                <label>Số điện thoại</label>
                <input type="text" name="phone" value="<%= hdrEscape(phoneValue) %>" maxlength="11">
                <div class="form-hint">Gồm 9-11 chữ số (có thể để trống).</div>
            </div>
            <div class="form-group">
                <label>Địa chỉ giao hàng</label>
                <textarea name="address" rows="3" maxlength="255"><%= hdrEscape(addressValue) %></textarea>
            </div>
            <input type="submit" class="btn btn-success" value="Lưu thay đổi">
        </form>
    </div>

    <div class="card">
        <h3>Đổi mật khẩu</h3>
        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="changePassword">
            <div class="form-group">
                <label>Mật khẩu cũ</label>
                <input type="password" name="oldPassword" required>
            </div>
            <div class="form-group">
                <label>Mật khẩu mới</label>
                <input type="password" name="newPassword" required minlength="6">
                <div class="form-hint">Tối thiểu 6 ký tự.</div>
            </div>
            <div class="form-group">
                <label>Xác nhận mật khẩu mới</label>
                <input type="password" name="confirmPassword" required minlength="6">
            </div>
            <input type="submit" class="btn btn-warning" value="Đổi mật khẩu">
        </form>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
