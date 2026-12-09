<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.bean.Order" %>
<%@ page import="model.bean.OrderDetail" %>
<%@ include file="includes/header.jsp" %>
<%
    if (currentUser == null || !currentUser.isRoles()) {
        response.sendRedirect("HomeServlet");
        return;
    }

    List<Order> orderList = (List<Order>) request.getAttribute("ORDER_LIST");
    Map<Integer, List<OrderDetail>> detailsMap = (Map<Integer, List<OrderDetail>>) request.getAttribute("DETAILS_MAP");
    if (orderList == null) {
        response.sendRedirect("AdminOrderServlet");
        return;
    }

    String successMsg = (String) session.getAttribute("ADMIN_ORDER_SUCCESS");
    if (successMsg != null) {
        session.removeAttribute("ADMIN_ORDER_SUCCESS");
    }
    String errorMsg = (String) session.getAttribute("ADMIN_ORDER_ERROR");
    if (errorMsg != null) {
        session.removeAttribute("ADMIN_ORDER_ERROR");
    }

    DecimalFormat df = new DecimalFormat("#,###");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
    String[] statusOptions = { "Chờ xác nhận", "Đang giao hàng", "Đã giao hàng", "Đã hủy" };
%>

<div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 18px;">
    <h2 style="color: #3e2723;">Quản Trị Toàn Bộ Đơn Đặt Hàng (<%= orderList.size() %> đơn)</h2>
    <div style="display: flex; gap: 8px;">
        <a href="AdminProductServlet" class="btn btn-outline">&larr; Quản lý Sản phẩm</a>
        <a href="AdminUserServlet" class="btn btn-outline">Quản lý Người dùng &rarr;</a>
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

<% if (orderList.isEmpty()) { %>
    <div style="background: #ffffff; padding: 35px; text-align: center; border-radius: 8px; border: 1px solid #d7ccc8;">
        <h3 style="color: #5d4037;">Hiện chưa có đơn đặt hàng nào trong hệ thống!</h3>
    </div>
<% } else { %>
    <% for (Order o : orderList) {
           String badgeBg = "#fff3e0";
           String badgeColor = "#e65100";
           if ("Đang giao hàng".equals(o.getStatus())) {
               badgeBg = "#e3f2fd";
               badgeColor = "#1565c0";
           } else if ("Đã giao hàng".equals(o.getStatus())) {
               badgeBg = "#e8f5e9";
               badgeColor = "#2e7d32";
           } else if ("Đã hủy".equals(o.getStatus())) {
               badgeBg = "#ffebee";
               badgeColor = "#c62828";
           }
    %>
        <div style="background: #ffffff; padding: 20px; border-radius: 8px; border: 1px solid #d7ccc8; margin-bottom: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
            <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; border-bottom: 1px solid #efebe9; padding-bottom: 12px; margin-bottom: 12px;">
                <div>
                    <strong style="font-size: 16px; color: #3e2723;">Đơn hàng #<%= o.getOrderId() %></strong>
                    <span style="margin: 0 8px; color: #bcaaa4;">|</span>
                    <span>Khách hàng: <strong style="color: #5d4037;"><%= o.getUsername() %></strong></span>
                    <span style="margin: 0 8px; color: #bcaaa4;">|</span>
                    <span>Ngày đặt: <%= o.getOrderDate() != null ? sdf.format(o.getOrderDate()) : "" %></span>
                </div>

                <form action="AdminOrderServlet" method="post" style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap;">
                    <input type="hidden" name="orderId" value="<%= o.getOrderId() %>" />
                    <span style="background: <%= badgeBg %>; color: <%= badgeColor %>; padding: 4px 11px; border-radius: 12px; font-weight: 700; font-size: 13px;">
                        <%= o.getStatus() %>
                    </span>
                    <select name="status" style="padding: 6px 10px; border: 1px solid #bcaaa4; border-radius: 4px; font-size: 13.5px; background: #fff;">
                        <% for (String st : statusOptions) { %>
                            <option value="<%= st %>" <%= st.equals(o.getStatus()) ? "selected" : "" %>><%= st %></option>
                        <% } %>
                    </select>
                    <button type="submit" class="btn" style="padding: 6px 12px; font-size: 13px;">
                        Cập nhật trạng thái
                    </button>
                </form>
            </div>

            <p style="margin-bottom: 12px; font-size: 14px;">
                <strong>Địa chỉ giao hàng:</strong> <%= o.getShippingAddress() %>
            </p>

            <table class="data-table">
                <thead>
                    <tr>
                        <th style="width: 90px;">Mã SP</th>
                        <th>Tên sản phẩm trong đơn</th>
                        <th>Đơn giá lúc mua</th>
                        <th style="width: 100px;">Số lượng</th>
                        <th>Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <% List<OrderDetail> details = (detailsMap != null) ? detailsMap.get(o.getOrderId()) : null;
                       if (details != null && !details.isEmpty()) {
                           for (OrderDetail d : details) { %>
                        <tr>
                            <td>#<%= d.getProductId() %></td>
                            <td><strong><%= d.getProductName() != null ? d.getProductName() : ("Sản phẩm #" + d.getProductId()) %></strong></td>
                            <td><%= df.format(d.getUnitPrice()) %> VNĐ</td>
                            <td><%= d.getQuantity() %></td>
                            <td style="font-weight: 600;"><%= df.format(d.getUnitPrice() * d.getQuantity()) %> VNĐ</td>
                        </tr>
                    <%     }
                       } else { %>
                        <tr>
                            <td colspan="5" style="text-align: center; color: #8d6e63;">Không có chi tiết sản phẩm.</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>

            <div style="text-align: right; margin-top: 12px; font-size: 16px;">
                Tổng thanh toán đơn hàng: <strong style="color: #bf360c; font-size: 19px;"><%= df.format(o.getTotalAmount()) %> VNĐ</strong>
            </div>
        </div>
    <% } %>
<% } %>

<%@ include file="includes/footer.jsp" %>
