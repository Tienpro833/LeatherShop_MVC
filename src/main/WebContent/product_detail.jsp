<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="model.bean.Product" %>
<%@ include file="includes/header.jsp" %>
<%
    Product product = (Product) request.getAttribute("PRODUCT");
    if (product == null) {
        // Truy cập trực tiếp product_detail.jsp -> đi qua Servlet cho đúng mô hình MVC
        response.sendRedirect("HomeServlet");
        return;
    }
    DecimalFormat df = new DecimalFormat("#,###");
    String imageUrl = (product.getImageUrl() != null && !product.getImageUrl().isEmpty())
            ? product.getImageUrl() : "images/tui-cong-so.jpg";
%>

<div class="breadcrumb">
    <a href="HomeServlet">Trang chủ</a> &rsaquo;
    <%= product.getCategoryName() != null ? hdrEscape(product.getCategoryName()) : "Sản phẩm" %> &rsaquo;
    <%= hdrEscape(product.getProductName()) %>
</div>

<div class="card">
    <div class="detail-wrap">
        <div class="detail-img">
            <img src="<%= hdrEscape(imageUrl) %>" alt="<%= hdrEscape(product.getProductName()) %>"
                 onerror="this.onerror=null;this.src='images/tui-cong-so.jpg';">
        </div>

        <div class="detail-info">
            <h2><%= hdrEscape(product.getProductName()) %></h2>
            <% if (product.getCategoryName() != null) { %>
                <span class="detail-cate"><%= hdrEscape(product.getCategoryName()) %></span>
            <% } %>
            <div class="detail-price"><%= df.format(product.getPrice()) %> VNĐ</div>

            <% if (product.getStock() > 0) { %>
                <p class="stock-ok">Còn hàng: <%= product.getStock() %> sản phẩm</p>
            <% } else { %>
                <p class="stock-out">Tạm hết hàng</p>
            <% } %>

            <p class="detail-desc"><%= (product.getDescription() != null && !product.getDescription().isEmpty())
                    ? hdrEscape(product.getDescription()) : "Sản phẩm đồ da thủ công chính hãng." %></p>

            <% if (product.getStock() > 0) { %>
                <form action="CartServlet" method="post">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="id" value="<%= product.getProductId() %>">
                    <div class="buy-row">
                        <label for="quantity"><strong>Số lượng:</strong></label>
                        <input class="qty-input" type="number" id="quantity" name="quantity"
                               value="1" min="1" max="<%= product.getStock() %>">
                        <input type="submit" class="btn" value="Thêm vào giỏ hàng">
                        <a href="HomeServlet" class="btn btn-outline">&larr; Tiếp tục xem</a>
                    </div>
                </form>
            <% } else { %>
                <div class="buy-row">
                    <span class="btn" style="background-color: #bdbdbd; border-color: #bdbdbd; cursor: not-allowed;">Tạm hết hàng</span>
                    <a href="HomeServlet" class="btn btn-outline">&larr; Quay lại trang chủ</a>
                </div>
            <% } %>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
