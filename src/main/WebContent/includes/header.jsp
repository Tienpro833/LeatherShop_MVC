<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="model.bean.User" %>
<%!
    // Chống lỗi hiển thị / XSS: đổi các ký tự đặc biệt HTML (dùng trong header.jsp và các trang của Chansina)
    private String hdrEscape(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
%>
<%
    /* Biến currentUser được cả dự án dùng chung (checkout, order_history, admin_*...) - KHÔNG đổi tên */
    User currentUser = (User) session.getAttribute("USER_SESSION");

    Map<?, ?> hdrCart = (Map<?, ?>) session.getAttribute("CART_SESSION");
    int hdrCartCount = (hdrCart == null) ? 0 : hdrCart.size();
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>LeatherShop MVC - Đồ da thủ công cao cấp</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="site-header">
    <div class="header-top">
        <a class="site-logo" href="HomeServlet">&#129523; LeatherShop MVC</a>
        <% if (currentUser != null) { %>
            <div class="welcome-text">
                Welcome, <strong><%= hdrEscape(currentUser.getFullname()) %></strong>
                <span class="role-tag <%= currentUser.isRoles() ? "admin" : "" %>"><%= currentUser.isRoles() ? "Admin" : "Users" %></span>
            </div>
        <% } else { %>
            <div class="welcome-text">Chào mừng bạn đến với cửa hàng đồ da</div>
        <% } %>
    </div>
    <div class="site-nav">
        <div class="nav-inner">
            <a href="HomeServlet">Trang chủ</a>
            <% if (currentUser == null) { %>
                <a href="login.jsp">Đăng nhập</a>
                <a href="register.jsp">Đăng ký</a>
            <% } else { %>
                <a href="CartServlet">Giỏ hàng (<%= hdrCartCount %>)</a>
                <a href="OrderHistoryServlet">Đơn hàng của tôi</a>
                <a href="ProfileServlet">Tài khoản cá nhân</a>
                <% if (currentUser.isRoles()) { %>
                    <a class="nav-admin" href="AdminProductServlet">Quản lý Sản phẩm</a>
                    <a class="nav-admin" href="AdminOrderServlet">Quản lý Đơn hàng</a>
                    <a class="nav-admin" href="AdminUserServlet">Quản lý Người dùng</a>
                <% } %>
                <a class="nav-right" href="LogoutServlet">Đăng xuất</a>
            <% } %>
        </div>
    </div>
</div>
<div class="main-content">
