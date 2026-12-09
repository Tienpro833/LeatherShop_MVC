  <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.bean.Order" %>
<%@ page import="model.bean.OrderDetail" %>
<%@ include file="includes/header.jsp" %>
<%
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Order> orderList = (List<Order>) request.getAttribute("ORDER_LIST");
    Map<Integer, List<OrderDetail>> detailsMap = (Map<Integer, List<OrderDetail>>) request.getAttribute("DETAILS_MAP");
    if (orderList == null) {
        response.sendRedirect("OrderHistoryServlet");
        return;
    }

    String orderSuccessMsg = (String) session.getAttribute("ORDER_SUCCESS_MSG");
    if (orderSuccessMsg != null) {
        session.removeAttribute("ORDER_SUCCESS_MSG");
    }

    DecimalFormat df = new DecimalFormat("#,###");
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>

<h2 style="color: #3e2723; margin-bottom: 15px;">Lịch Sử Đơn Hàng Của Tôi</h2>

<% if (orderSuccessMsg != null) { %>
    <div style="background: #e8f5e9; color: #2e7d32; border: 1px solid #a5d6a7; padding: 12px; border-radius: 4px; margin-bottom: 15px;">
        <strong><%= orderSuccessMsg %></strong>
    </div>
<% } %>

<% if (orderList.isEmpty()) { %>
    <div style="background: #fff; padding: 30px; text-align: center; border-radius: 8px; border: 1px solid #d7ccc8;">
        <h3 style="color: #5d4037; margin-bottom: 12px;">Bạn chưa có đơn hàng nào!</h3>
        <a href="HomeServlet" class="btn">Mua sắm ngay</a>
    </div>
<% } else { %>
    <% for (Order o : orderList) { %>
        <div style="background: #fff; padding: 18px; border-radius: 8px; border: 1px solid #d7ccc8; margin-bottom: 20px;">
            <div style="display: flex; justify-content: space-between; flex-wrap: wrap; border-bottom: 1px solid #efebe9; padding-bottom: 10px; margin-bottom: 10px;">
                <div>
                    <strong>Mã đơn hàng: #<%= o.getOrderId() %></strong> | 
                    <span>Ngày đặt: <%= o.getOrderDate() != null ? sdf.format(o.getOrderDate()) : "" %></span>
                </div>
                <div>
                    Trạng thái: <span style="background: #fff3e0; color: #e65100; padding: 3px 10px; border-radius: 12px; font-weight: bold;"><%= o.getStatus() %></span>
                </div>
            </div>

            <p style="margin-bottom: 10px; font-size: 14px;"><strong>Địa chỉ nhận hàng:</strong> <%= o.getShippingAddress() %></p>

            <table class="data-table">
                <thead>
                    <tr>
                        <th>Sản phẩm</th>
                        <th>Đơn giá lúc mua</th>
                        <th>Số lượng</th>
                        <th>Thành tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <% List<OrderDetail> details = detailsMap.get(o.getOrderId());
                       if (details != null) {
                           for (OrderDetail d : details) { %>
                        <tr>
                            <td><%= d.getProductName() %></td>
                            <td><%= df.format(d.getUnitPrice()) %> VNĐ</td>
                            <td><%= d.getQuantity() %></td>
                            <td><%= df.format(d.getUnitPrice() * d.getQuantity()) %> VNĐ</td>
                        </tr>
                    <%     }
                       } %>
                </tbody>
            </table>

            <div style="text-align: right; margin-top: 12px; font-size: 16px;">
                Tổng tiền đơn hàng: <strong style="color: #bf360c; font-size: 18px;"><%= df.format(o.getTotalAmount()) %> VNĐ</strong>
            </div>
        </div>
    <% } %>
<% } %>

<%@ include file="includes/footer.jsp" %>
