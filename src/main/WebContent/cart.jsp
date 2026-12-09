<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="model.bean.CartItem" %>
<%@ include file="includes/header.jsp" %>
<%
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART_SESSION");
    Double totalAmount = (Double) request.getAttribute("TOTAL_AMOUNT");
    if (totalAmount == null) {
        response.sendRedirect("CartServlet");
        return;
    }
    String cartMsg = (String) request.getAttribute("CART_MSG");
    DecimalFormat df = new DecimalFormat("#,###");
%>

<h2 style="color: #3e2723; margin-bottom: 15px;">Giỏ Hàng Đồ Da Của Bạn</h2>

<% if (cartMsg != null) { %>
    <div style="background: #fff3e0; color: #e65100; border: 1px solid #ffb74d; padding: 10px; border-radius: 4px; margin-bottom: 15px;">
        <strong><%= cartMsg %></strong>
    </div>
<% } %>

<% if (cart == null || cart.isEmpty()) { %>
    <div style="background: #fff; padding: 35px; text-align: center; border-radius: 8px; border: 1px solid #d7ccc8;">
        <h3 style="color: #5d4037; margin-bottom: 15px;">Giỏ hàng của bạn hiện đang trống!</h3>
        <a href="HomeServlet" class="btn">Tiếp tục chọn mua đồ da</a>
    </div>
<% } else { %>
    <table class="data-table">
        <thead>
            <tr>
                <th>Hình ảnh</th>
                <th>Tên sản phẩm</th>
                <th>Đơn giá</th>
                <th>Số lượng</th>
                <th>Thành tiền</th>
                <th>Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <% for (CartItem item : cart.values()) { %>
                <tr>
                    <td style="width: 90px; text-align: center;">
                        <img src="<%= item.getProduct().getImageUrl() %>" alt="" style="width: 70px; height: 60px; object-fit: cover; border-radius: 4px;">
                    </td>
                    <td><strong><%= item.getProduct().getProductName() %></strong></td>
                    <td><%= df.format(item.getProduct().getPrice()) %> VNĐ</td>
                    <td>
                        <form action="CartServlet" method="post" style="display: flex; gap: 6px; align-items: center;">
                            <input type="hidden" name="action" value="update" />
                            <input type="hidden" name="id" value="<%= item.getProduct().getProductId() %>" />
                            <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" max="<%= item.getProduct().getStock() %>"
                                   style="width: 65px; padding: 5px; border: 1px solid #bcaaa4; border-radius: 4px;" />
                            <input type="submit" value="Cập nhật" class="btn" style="padding: 5px 10px; font-size: 13px;" />
                        </form>
                    </td>
                    <td style="color: #bf360c; font-weight: bold;"><%= df.format(item.getSubtotal()) %> VNĐ</td>
                    <td>
                        <a href="CartServlet?action=remove&id=<%= item.getProduct().getProductId() %>"
                           class="btn btn-danger" style="padding: 5px 10px; font-size: 13px;"
                           onclick="return confirm('Xóa sản phẩm này khỏi giỏ hàng?');">Xóa</a>
                    </td>
                </tr>
            <% } %>
        </tbody>
    </table>

    <div style="background: #fff; padding: 20px; border: 1px solid #d7ccc8; border-radius: 8px; margin-top: 20px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 15px;">
        <div>
            <a href="HomeServlet" class="btn" style="background-color: #8d6e63;">&larr; Tiếp tục mua sắm</a>
        </div>
        <div style="text-align: right;">
            <span style="font-size: 18px;">Tổng cộng thanh toán: </span>
            <strong style="font-size: 22px; color: #bf360c;"><%= df.format(totalAmount) %> VNĐ</strong>
            <div style="margin-top: 12px;">
                <a href="CheckoutServlet" class="btn btn-success" style="font-size: 16px; padding: 10px 20px;">Tiến hành đặt hàng &rarr;</a>
            </div>
        </div>
    </div>
<% } %>

<%@ include file="includes/footer.jsp" %>
