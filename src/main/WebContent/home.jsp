<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ include file="includes/header.jsp" %>
<%
    List<Product> productList = (List<Product>) request.getAttribute("PRODUCT_LIST");
    if (productList == null) {
        response.sendRedirect("HomeServlet");
        return;
    }

    List<Category> categoryList = (List<Category>) request.getAttribute("CATEGORY_LIST");
    String searchKeyword = (String) request.getAttribute("SEARCH_KEYWORD");
    if (searchKeyword == null) {
        searchKeyword = "";
    }
    Integer selectedCategoryObj = (Integer) request.getAttribute("SELECTED_CATEGORY_ID");
    int selectedCategoryId = (selectedCategoryObj != null) ? selectedCategoryObj : 0;

    String encodedKeyword = URLEncoder.encode(searchKeyword, "UTF-8");
    DecimalFormat df = new DecimalFormat("#,###");
%>

<!-- Banner giới thiệu cửa hàng -->
<div style="background: linear-gradient(135deg, #4e342e 0%, #6d4c41 100%); color: #fff8f0; padding: 26px 28px; border-radius: 10px; margin-bottom: 22px; box-shadow: 0 3px 10px rgba(62,39,35,0.16);">
    <h1 style="font-size: 26px; margin-bottom: 6px; color: #ffe0b2;">Bộ Sưu Tập Đồ Da Thủ Công Cao Cấp</h1>
    <p style="font-size: 14.5px; color: #efebe9;">Chất liệu da bò thật 100% &mdash; Chế tác tỉ mỉ, lịch lãm và bền bỉ theo thời gian.</p>
</div>

<!-- Thanh Tìm kiếm & Lọc kết hợp theo Danh mục -->
<div style="background: #ffffff; padding: 18px 20px; border-radius: 8px; border: 1px solid #d7ccc8; margin-bottom: 22px; box-shadow: 0 1px 4px rgba(0,0,0,0.05);">
    <form action="HomeServlet" method="get" style="display: flex; flex-wrap: wrap; gap: 10px; align-items: center; margin-bottom: 14px;">
        <input type="text" name="keyword" value="<%= searchKeyword %>"
               placeholder="Nhập tên sản phẩm cần tìm (ví dụ: Oxford, Túi, Ví...)"
               style="flex: 1; min-width: 240px; padding: 9px 12px; border: 1px solid #bcaaa4; border-radius: 5px; font-size: 14px;" />

        <select name="categoryId" style="padding: 9px 12px; border: 1px solid #bcaaa4; border-radius: 5px; font-size: 14px; min-width: 190px; background: #fff;">
            <option value="0" <%= (selectedCategoryId == 0) ? "selected" : "" %>>-- Tất cả danh mục --</option>
            <% if (categoryList != null) {
                   for (Category cat : categoryList) { %>
                <option value="<%= cat.getCategoryId() %>" <%= (selectedCategoryId == cat.getCategoryId()) ? "selected" : "" %>>
                    <%= cat.getCategoryName() %>
                </option>
            <%     }
               } %>
        </select>

        <button type="submit" class="btn">Tìm kiếm &amp; Lọc</button>
        <% if (!searchKeyword.isEmpty() || selectedCategoryId > 0) { %>
            <a href="HomeServlet" class="btn" style="background-color: #8d6e63;">Xóa bộ lọc</a>
        <% } %>
    </form>

    <!-- Thanh lọc nhanh theo danh mục -->
    <div style="display: flex; flex-wrap: wrap; gap: 8px; align-items: center;">
        <span style="font-size: 13.5px; font-weight: 600; color: #5d4037; margin-right: 4px;">Danh mục nhanh:</span>
        <a href="HomeServlet<%= !searchKeyword.isEmpty() ? "?keyword=" + encodedKeyword : "" %>"
           style="padding: 6px 14px; border-radius: 20px; font-size: 13.5px; font-weight: 600; border: 1px solid #8d6e63; <%= (selectedCategoryId == 0) ? "background-color: #4e342e; color: #fff;" : "background-color: #faf6f3; color: #4e342e;" %>">
            Tất cả
        </a>
        <% if (categoryList != null) {
               for (Category cat : categoryList) {
                   boolean isActive = (selectedCategoryId == cat.getCategoryId());
                   String filterUrl = "HomeServlet?categoryId=" + cat.getCategoryId()
                           + (!searchKeyword.isEmpty() ? "&keyword=" + encodedKeyword : "");
        %>
            <a href="<%= filterUrl %>"
               style="padding: 6px 14px; border-radius: 20px; font-size: 13.5px; font-weight: 600; border: 1px solid #8d6e63; <%= isActive ? "background-color: #4e342e; color: #fff;" : "background-color: #faf6f3; color: #4e342e;" %>">
                <%= cat.getCategoryName() %>
            </a>
        <%     }
           } %>
    </div>
</div>

<!-- Hiển thị kết quả danh sách sản phẩm -->
<% if (productList.isEmpty()) { %>
    <div style="background: #ffffff; padding: 40px 25px; text-align: center; border-radius: 8px; border: 1px solid #d7ccc8;">
        <h3 style="color: #bf360c; margin-bottom: 10px;">Không tìm thấy sản phẩm đồ da nào phù hợp!</h3>
        <p style="color: #6d4c41; margin-bottom: 18px;">
            Không có sản phẩm nào khớp với tiêu chí tìm kiếm
            <% if (!searchKeyword.isEmpty()) { %>từ khóa <strong>"<%= searchKeyword %>"</strong><% } %>
            của bạn.
        </p>
        <a href="HomeServlet" class="btn">Xem toàn bộ sản phẩm</a>
    </div>
<% } else { %>
    <div style="margin-bottom: 14px; font-size: 14px; color: #5d4037;">
        Hiển thị <strong><%= productList.size() %></strong> sản phẩm đồ da
        <% if (!searchKeyword.isEmpty()) { %>
            cho từ khóa <strong>"<%= searchKeyword %>"</strong>
        <% } %>
    </div>

    <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(265px, 1fr)); gap: 20px;">
        <% for (Product p : productList) { %>
            <div style="background: #ffffff; border: 1px solid #d7ccc8; border-radius: 8px; overflow: hidden; display: flex; flex-direction: column; box-shadow: 0 2px 6px rgba(0,0,0,0.06);">
                <div style="height: 195px; background-color: #efebe9; overflow: hidden; position: relative;">
                    <img src="<%= (p.getImageUrl() != null && !p.getImageUrl().isEmpty()) ? p.getImageUrl() : "images/tui-cong-so.jpg" %>"
                         alt="<%= p.getProductName() %>"
                         onerror="this.onerror=null;this.src='images/tui-cong-so.jpg';"
                         style="width: 100%; height: 100%; object-fit: cover;" />
                    <% if (p.getCategoryName() != null) { %>
                        <span style="position: absolute; top: 10px; left: 10px; background: rgba(62,39,35,0.88); color: #ffe0b2; font-size: 12px; font-weight: 600; padding: 3px 10px; border-radius: 12px;">
                            <%= p.getCategoryName() %>
                        </span>
                    <% } %>
                </div>

                <div style="padding: 16px; flex: 1; display: flex; flex-direction: column; justify-content: space-between;">
                    <div>
                        <h3 style="font-size: 16.5px; color: #3e2723; margin-bottom: 6px; min-height: 44px;">
                            <%= p.getProductName() %>
                        </h3>
                        <p style="font-size: 13px; color: #6d4c41; margin-bottom: 12px; min-height: 38px;">
                            <%= (p.getDescription() != null && !p.getDescription().isEmpty()) ? p.getDescription() : "Sản phẩm đồ da thủ công chính hãng." %>
                        </p>
                    </div>

                    <div>
                        <div style="display: flex; justify-content: space-between; align-items: baseline; margin-bottom: 12px;">
                            <span style="font-size: 18px; font-weight: 700; color: #bf360c;">
                                <%= df.format(p.getPrice()) %> VNĐ
                            </span>
                            <% if (p.getStock() > 0) { %>
                                <span style="font-size: 12.5px; color: #2e7d32; font-weight: 600;">Còn <%= p.getStock() %> SP</span>
                            <% } else { %>
                                <span style="font-size: 12.5px; color: #c62828; font-weight: 600;">Hết hàng</span>
                            <% } %>
                        </div>

                        <div style="display: flex; gap: 8px;">
                            <a href="ProductDetailServlet?id=<%= p.getProductId() %>"
                               class="btn btn-outline"
                               style="flex: 1; text-align: center; padding: 8px 10px; font-size: 13px;">
                                Xem chi tiết
                            </a>
                            <% if (p.getStock() > 0) { %>
                                <a href="CartServlet?action=add&id=<%= p.getProductId() %>"
                                   class="btn"
                                   style="flex: 1.15; text-align: center; padding: 8px 10px; font-size: 13px;">
                                    Thêm vào giỏ
                                </a>
                            <% } else { %>
                                <span class="btn" style="flex: 1.15; text-align: center; padding: 8px 10px; font-size: 13px; background-color: #bdbdbd; cursor: not-allowed;">
                                    Tạm hết hàng
                                </span>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>
    </div>
<% } %>

<%@ include file="includes/footer.jsp" %>
