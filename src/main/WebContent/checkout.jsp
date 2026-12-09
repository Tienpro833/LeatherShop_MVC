<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="model.bean.CartItem" %>
<%@ include file="includes/header.jsp" %>
<%
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART_SESSION");
    Double totalAmount = (Double) request.getAttribute("TOTAL_AMOUNT");
    if (cart == null || cart.isEmpty() || totalAmount == null) {
        response.sendRedirect("CartServlet");
        return;
    }
    String errorMsg = (String) request.getAttribute("ERROR_MSG");
    DecimalFormat df = new DecimalFormat("#,###");
%>

<h2 style="color: #3e2723; margin-bottom: 15px;">Xác Nhận Đặt Hàng</h2>

<% if (errorMsg != null) { %>
    <div style="background: #ffebee; color: #c62828; border: 1px solid #ef9a9a; padding: 10px; border-radius: 4px; margin-bottom: 15px;">
        <strong><%= errorMsg %></strong>
    </div>
<% } %>

<div style="display: flex; flex-wrap: wrap; gap: 25px;">
    <div style="flex: 1; min-width: 300px; background: #fff; padding: 20px; border-radius: 8px; border: 1px solid #d7ccc8;">
        <h3 style="margin-bottom: 15px; color: #5d4037;">Thông Tin Người Nhận</h3>
        <form action="CheckoutServlet" method="post">
            <div style="margin-bottom: 12px;">
                <label style="display: block; font-weight: 500;">Họ tên người nhận:</label>
                <input type="text" value="<%= currentUser.getFullname() %>" readonly
                       style="width: 100%; padding: 8px; background: #efebe9; border: 1px solid #bcaaa4; border-radius: 4px;" />
            </div>
            <div style="margin-bottom: 12px;">
                <label style="display: block; font-weight: 500;">Số điện thoại liên hệ:</label>
                <input type="text" value="<%= currentUser.getPhone() != null ? currentUser.getPhone() : "" %>" readonly
                       style="width: 100%; padding: 8px; background: #efebe9; border: 1px solid #bcaaa4; border-radius: 4px;" />
            </div>
            <div style="margin-bottom: 18px;">
                <label style="display: block; font-weight: 500;">Địa chỉ giao hàng chi tiết *:</label>
                <textarea name="shippingAddress" rows="3" required
                          style="width: 100%; padding: 8px; border: 1px solid #bcaaa4; border-radius: 4px;"><%= currentUser.getAddress() != null ? currentUser.getAddress() : "" %></textarea>
            </div>
            <div style="display: flex; gap: 10px;">
                <input type="submit" value="Xác nhận đặt hàng" class="btn btn-success" style="flex: 1;" />
                <a href="CartServlet" class="btn" style="background-color: #8d6e63;">Quay lại giỏ</a>
            </div>
        </form>
    </div>

    <div style="flex: 1.2; min-width: 320px; background: #fff; padding: 20px; border-radius: 8px; border: 1px solid #d7ccc8;">
        <h3 style="margin-bottom: 15px; color: #5d4037;">Tóm Tắt Đơn Hàng</h3>
        <table class="data-table">
            <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>SL</th>
                    <th>Thành tiền</th>
                </tr>
            </thead>
            <tbody>
                <% for (CartItem item : cart.values()) { %>
                    <tr>
                        <td><%= item.getProduct().getProductName() %></td>
                        <td><%= item.getQuantity() %></td>
                        <td><%= df.format(item.getSubtotal()) %> VNĐ</td>
                    </tr>
                <% } %>
            </tbody>
        </table>
        <div style="text-align: right; margin-top: 15px; font-size: 18px;">
            Tổng thanh toán: <strong style="color: #bf360c; font-size: 22px;"><%= df.format(totalAmount) %> VNĐ</strong>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
