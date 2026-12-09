<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="model.bean.User" %>
<%@ include file="includes/header.jsp" %>
<%
    if (currentUser == null || !currentUser.isRoles()) {
        response.sendRedirect("HomeServlet");
        return;
    }

    List<User> userList = (List<User>) request.getAttribute("USER_LIST");
    if (userList == null) {
        response.sendRedirect("AdminUserServlet");
        return;
    }

    String successMsg = (String) session.getAttribute("ADMIN_USER_SUCCESS");
    if (successMsg != null) {
        session.removeAttribute("ADMIN_USER_SUCCESS");
    }
    String errorMsg = (String) session.getAttribute("ADMIN_USER_ERROR");
    if (errorMsg != null) {
        session.removeAttribute("ADMIN_USER_ERROR");
    }
%>

<div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 18px;">
    <h2 style="color: #3e2723;">Quản Trị Tài Khoản Người Dùng (<%= userList.size() %> tài khoản)</h2>
    <div style="display: flex; gap: 8px;">
        <a href="AdminProductServlet" class="btn btn-outline">&larr; Quản lý Sản phẩm</a>
        <a href="AdminOrderServlet" class="btn btn-outline">&larr; Quản lý Đơn hàng</a>
    </div>
</div>

<% if (successMsg != null) { %>
    <div style="background-color: #e8f5e9; color: #2e7d32; border: 1px solid #a5d6a7; padding: 12px 15px; border-radius: 5px; margin-bottom: 16px;">
        <strong><%= successMsg %></strong>
    </div>
<% } %>

<% if (errorMsg != null) { %>
    <div style="background-color: #ffebee; color: #c62828; border: 1px solid #ef9a9a; padding: 12px 15px; border-radius: 5px; margin-bottom: 16px;">
        <strong><%= errorMsg %></strong>
    </div>
<% } %>

<table class="data-table">
    <thead>
        <tr>
            <th>Tên đăng nhập</th>
            <th>Họ và tên</th>
            <th>Số điện thoại</th>
            <th>Địa chỉ</th>
            <th style="width: 120px;">Vai trò</th>
            <th style="width: 265px; text-align: center;">Thao tác phân quyền / Xóa</th>
        </tr>
    </thead>
    <tbody>
        <% if (userList.isEmpty()) { %>
            <tr>
                <td colspan="6" style="text-align: center; padding: 20px; color: #6d4c41;">Chưa có tài khoản nào trong hệ thống.</td>
            </tr>
        <% } else {
               for (User u : userList) {
                   boolean isSelf = currentUser.getUsername().equalsIgnoreCase(u.getUsername());
                   String encodedUser = URLEncoder.encode(u.getUsername(), "UTF-8");
        %>
            <tr>
                <td>
                    <strong><%= u.getUsername() %></strong>
                    <% if (isSelf) { %>
                        <span style="background: #efebe9; color: #5d4037; font-size: 11.5px; padding: 2px 6px; border-radius: 4px; margin-left: 4px;">Bạn</span>
                    <% } %>
                </td>
                <td><%= u.getFullname() %></td>
                <td><%= (u.getPhone() != null && !u.getPhone().isEmpty()) ? u.getPhone() : "-" %></td>
                <td><%= (u.getAddress() != null && !u.getAddress().isEmpty()) ? u.getAddress() : "-" %></td>
                <td>
                    <% if (u.isRoles()) { %>
                        <span style="background: #fff3e0; color: #e65100; border: 1px solid #ffb74d; padding: 3px 10px; border-radius: 12px; font-weight: 700; font-size: 12.5px;">
                            Admin
                        </span>
                    <% } else { %>
                        <span style="background: #e8f5e9; color: #2e7d32; border: 1px solid #a5d6a7; padding: 3px 10px; border-radius: 12px; font-weight: 600; font-size: 12.5px;">
                            Users
                        </span>
                    <% } %>
                </td>
                <td style="text-align: center;">
                    <% if (isSelf) { %>
                        <span style="font-size: 12.5px; color: #8d6e63; font-style: italic;">
                            Đang đăng nhập (Khóa tự hạ quyền / xóa)
                        </span>
                    <% } else { %>
                        <form action="AdminUserServlet" method="post" style="display: inline-block; margin-right: 4px;">
                            <input type="hidden" name="action" value="changeRole" />
                            <input type="hidden" name="username" value="<%= u.getUsername() %>" />
                            <input type="hidden" name="roles" value="<%= !u.isRoles() %>" />
                            <% if (u.isRoles()) { %>
                                <button type="submit" class="btn btn-warning" style="padding: 5px 10px; font-size: 12.5px;"
                                        onclick="return confirm('Hạ quyền tài khoản \'<%= u.getUsername() %>\' về Users?');">
                                    Hạ về Users
                                </button>
                            <% } else { %>
                                <button type="submit" class="btn btn-success" style="padding: 5px 10px; font-size: 12.5px;"
                                        onclick="return confirm('Cấp quyền Admin cho tài khoản \'<%= u.getUsername() %>\'?');">
                                    Cấp quyền Admin
                                </button>
                            <% } %>
                        </form>
                        <a href="AdminUserServlet?action=delete&username=<%= encodedUser %>"
                           class="btn btn-danger" style="padding: 5px 10px; font-size: 12.5px;"
                           onclick="return confirm('Bạn có chắc chắn muốn xóa tài khoản \'<%= u.getUsername() %>\'?');">
                            Xóa
                        </a>
                    <% } %>
                </td>
            </tr>
        <%     }
           } %>
    </tbody>
</table>

<%@ include file="includes/footer.jsp" %>
