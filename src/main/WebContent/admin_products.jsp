<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="model.bean.Category" %>
<%@ page import="model.bean.Product" %>
<%@ include file="includes/header.jsp" %>
<%
    if (currentUser == null || !currentUser.isRoles()) {
        response.sendRedirect("HomeServlet");
        return;
    }

    List<Product> productList = (List<Product>) request.getAttribute("PRODUCT_LIST");
    List<Category> categoryList = (List<Category>) request.getAttribute("CATEGORY_LIST");
    if (productList == null || categoryList == null) {
        response.sendRedirect("AdminProductServlet");
        return;
    }

    Product editProduct = (Product) request.getAttribute("EDIT_PRODUCT");
    boolean isEditMode = (editProduct != null);

    String successMsg = (String) session.getAttribute("ADMIN_SUCCESS_MSG");
    if (successMsg != null) {
        session.removeAttribute("ADMIN_SUCCESS_MSG");
    }
    String errorMsg = (String) session.getAttribute("ADMIN_ERROR_MSG");
    if (errorMsg != null) {
        session.removeAttribute("ADMIN_ERROR_MSG");
    }

    DecimalFormat df = new DecimalFormat("#,###");
%>

<div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; margin-bottom: 18px;">
    <h2 style="color: #3e2723;">Quản Trị Danh Mục Sản Phẩm Đồ Da</h2>
    <div style="display: flex; gap: 8px;">
        <a href="AdminOrderServlet" class="btn btn-outline">Quản lý Đơn hàng &rarr;</a>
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

<!-- Form tích hợp Thêm mới / Cập nhật sản phẩm đang chọn -->
<div style="background: #ffffff; padding: 22px; border-radius: 8px; border: 1px solid #d7ccc8; margin-bottom: 26px; box-shadow: 0 2px 6px rgba(0,0,0,0.06);">
    <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #efebe9; padding-bottom: 10px; margin-bottom: 16px;">
        <h3 style="color: <%= isEditMode ? "#e65100" : "#4e342e" %>;">
            <%= isEditMode ? ("Cập Nhật Sản Phẩm Đang Chọn (#" + editProduct.getProductId() + ")") : "Thêm Mới Sản Phẩm Đồ Da" %>
        </h3>
        <% if (isEditMode) { %>
            <a href="AdminProductServlet" class="btn" style="background-color: #8d6e63; font-size: 13px; padding: 6px 12px;">
                + Chuyển về chế độ Thêm mới
            </a>
        <% } %>
    </div>

    <form action="AdminProductServlet" method="post">
        <input type="hidden" name="formMode" value="<%= isEditMode ? "update" : "add" %>" />

        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(230px, 1fr)); gap: 14px; margin-bottom: 14px;">
            <% if (isEditMode) { %>
                <div>
                    <label style="display: block; font-weight: 600; font-size: 13.5px; margin-bottom: 5px;">Mã sản phẩm (Khóa chính - Readonly):</label>
                    <input type="text" name="productId" value="<%= editProduct.getProductId() %>" readonly
                           style="width: 100%; padding: 8px 10px; background-color: #efebe9; border: 1px solid #bcaaa4; border-radius: 4px; font-weight: 700; color: #5d4037;" />
                </div>
            <% } %>

            <div>
                <label style="display: block; font-weight: 600; font-size: 13.5px; margin-bottom: 5px;">Tên sản phẩm đồ da *:</label>
                <input type="text" name="productName" required
                       value="<%= isEditMode ? editProduct.getProductName() : "" %>"
                       placeholder="Ví dụ: Cặp Da Doanh Nhân"
                       style="width: 100%; padding: 8px 10px; border: 1px solid #bcaaa4; border-radius: 4px;" />
            </div>

            <div>
                <label style="display: block; font-weight: 600; font-size: 13.5px; margin-bottom: 5px;">Danh mục *:</label>
                <select name="categoryId" required
                        style="width: 100%; padding: 8px 10px; border: 1px solid #bcaaa4; border-radius: 4px; background: #fff;">
                    <% for (Category cat : categoryList) { %>
                        <option value="<%= cat.getCategoryId() %>"
                                <%= (isEditMode && editProduct.getCategoryId() == cat.getCategoryId()) ? "selected" : "" %>>
                            <%= cat.getCategoryName() %>
                        </option>
                    <% } %>
                </select>
            </div>

            <div>
                <label style="display: block; font-weight: 600; font-size: 13.5px; margin-bottom: 5px;">Giá bán (VNĐ) *:</label>
                <input type="number" name="price" min="0" step="1000" required
                       value="<%= isEditMode ? (long) editProduct.getPrice() : "" %>"
                       placeholder="Ví dụ: 1850000"
                       style="width: 100%; padding: 8px 10px; border: 1px solid #bcaaa4; border-radius: 4px;" />
            </div>

            <div>
                <label style="display: block; font-weight: 600; font-size: 13.5px; margin-bottom: 5px;">Số lượng tồn kho *:</label>
                <input type="number" name="stock" min="0" required
                       value="<%= isEditMode ? editProduct.getStock() : "10" %>"
                       style="width: 100%; padding: 8px 10px; border: 1px solid #bcaaa4; border-radius: 4px;" />
            </div>

            <div>
                <label style="display: block; font-weight: 600; font-size: 13.5px; margin-bottom: 5px;">Đường dẫn hình ảnh (Image URL):</label>
                <input type="text" name="imageUrl"
                       value="<%= (isEditMode && editProduct.getImageUrl() != null) ? editProduct.getImageUrl() : "images/tui-cong-so.jpg" %>"
                       placeholder="images/tui-cong-so.jpg"
                       style="width: 100%; padding: 8px 10px; border: 1px solid #bcaaa4; border-radius: 4px;" />
            </div>
        </div>

        <div style="margin-bottom: 16px;">
            <label style="display: block; font-weight: 600; font-size: 13.5px; margin-bottom: 5px;">Mô tả chi tiết sản phẩm:</label>
            <textarea name="description" rows="2"
                      placeholder="Nhập mô tả chất liệu da, kích thước, kiểu dáng..."
                      style="width: 100%; padding: 8px 10px; border: 1px solid #bcaaa4; border-radius: 4px;"><%= (isEditMode && editProduct.getDescription() != null) ? editProduct.getDescription() : "" %></textarea>
        </div>

        <div style="display: flex; gap: 10px;">
            <button type="submit" class="btn <%= isEditMode ? "btn-warning" : "btn-success" %>">
                <%= isEditMode ? "Lưu Cập Nhật Sản Phẩm" : "+ Thêm Sản Phẩm Mới" %>
            </button>
            <% if (isEditMode) { %>
                <a href="AdminProductServlet" class="btn" style="background-color: #8d6e63;">Hủy bỏ</a>
            <% } else { %>
                <button type="reset" class="btn" style="background-color: #8d6e63;">Nhập lại</button>
            <% } %>
        </div>
    </form>
</div>

<!-- Bảng danh sách toàn bộ sản phẩm -->
<h3 style="color: #3e2723; margin-bottom: 12px;">Danh Sách Sản Phẩm Hiện Có (<%= productList.size() %> sản phẩm)</h3>

<table class="data-table">
    <thead>
        <tr>
            <th style="width: 65px;">Mã SP</th>
            <th style="width: 85px;">Hình ảnh</th>
            <th>Tên sản phẩm</th>
            <th>Danh mục</th>
            <th>Giá bán</th>
            <th style="width: 90px;">Tồn kho</th>
            <th style="width: 155px; text-align: center;">Thao tác</th>
        </tr>
    </thead>
    <tbody>
        <% if (productList.isEmpty()) { %>
            <tr>
                <td colspan="7" style="text-align: center; padding: 20px; color: #6d4c41;">Chưa có sản phẩm nào trong hệ thống.</td>
            </tr>
        <% } else {
               for (Product p : productList) { %>
            <tr>
                <td><strong>#<%= p.getProductId() %></strong></td>
                <td>
                    <img src="<%= (p.getImageUrl() != null && !p.getImageUrl().isEmpty()) ? p.getImageUrl() : "images/tui-cong-so.jpg" %>"
                         alt=""
                         onerror="this.onerror=null;this.src='images/tui-cong-so.jpg';"
                         style="width: 64px; height: 48px; object-fit: cover; border-radius: 4px; border: 1px solid #d7ccc8;" />
                </td>
                <td>
                    <strong><%= p.getProductName() %></strong>
                    <% if (p.getDescription() != null && !p.getDescription().isEmpty()) { %>
                        <div style="font-size: 12.5px; color: #6d4c41; margin-top: 2px;"><%= p.getDescription() %></div>
                    <% } %>
                </td>
                <td><%= p.getCategoryName() != null ? p.getCategoryName() : ("Danh mục #" + p.getCategoryId()) %></td>
                <td style="color: #bf360c; font-weight: 700;"><%= df.format(p.getPrice()) %> VNĐ</td>
                <td>
                    <% if (p.getStock() > 0) { %>
                        <span style="background: #e8f5e9; color: #2e7d32; padding: 2px 8px; border-radius: 10px; font-weight: 600; font-size: 13px;"><%= p.getStock() %></span>
                    <% } else { %>
                        <span style="background: #ffebee; color: #c62828; padding: 2px 8px; border-radius: 10px; font-weight: 600; font-size: 13px;">0 (Hết)</span>
                    <% } %>
                </td>
                <td style="text-align: center;">
                    <a href="AdminProductServlet?action=edit&id=<%= p.getProductId() %>"
                       class="btn" style="padding: 5px 10px; font-size: 13px; margin-right: 4px;">
                        Sửa
                    </a>
                    <a href="AdminProductServlet?action=delete&id=<%= p.getProductId() %>"
                       class="btn btn-danger" style="padding: 5px 10px; font-size: 13px;"
                       onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm #<%= p.getProductId() %> - <%= p.getProductName().replace("'", "\\'") %>?');">
                        Xóa
                    </a>
                </td>
            </tr>
        <%     }
           } %>
    </tbody>
</table>

<%@ include file="includes/footer.jsp" %>
