package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.bean.Category;
import model.bean.Product;
import model.bean.User;
import model.bo.ProductBO;

@WebServlet("/AdminProductServlet")
public class AdminProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductBO productBO = new ProductBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Bảo mật phân quyền Lớp 1 (Controller): Chặn người chưa đăng nhập hoặc không phải Admin
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("USER_SESSION") : null;
        if (currentUser == null || !currentUser.isRoles()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String result = productBO.deleteProduct(currentUser, id);
                if ("SUCCESS".equals(result)) {
                    session.setAttribute("ADMIN_SUCCESS_MSG", "Đã xóa sản phẩm #" + id + " thành công!");
                } else {
                    session.setAttribute("ADMIN_ERROR_MSG", result);
                }
            } catch (NumberFormatException e) {
                session.setAttribute("ADMIN_ERROR_MSG", "Mã sản phẩm cần xóa không hợp lệ!");
            }
            response.sendRedirect("AdminProductServlet");
            return;
        } else if ("edit".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                Product editProduct = productBO.getProductById(id);
                if (editProduct != null) {
                    request.setAttribute("EDIT_PRODUCT", editProduct);
                } else {
                    session.setAttribute("ADMIN_ERROR_MSG", "Không tìm thấy sản phẩm #" + id + " để chỉnh sửa!");
                    response.sendRedirect("AdminProductServlet");
                    return;
                }
            } catch (NumberFormatException e) {
                session.setAttribute("ADMIN_ERROR_MSG", "Mã sản phẩm không hợp lệ!");
                response.sendRedirect("AdminProductServlet");
                return;
            }
        }

        List<Category> categoryList = productBO.getAllCategories();
        List<Product> productList = productBO.getAllProducts();

        request.setAttribute("CATEGORY_LIST", categoryList);
        request.setAttribute("PRODUCT_LIST", productList);

        RequestDispatcher rd = request.getRequestDispatcher("admin_products.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Bảo mật phân quyền Lớp 1 (Controller)
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("USER_SESSION") : null;
        if (currentUser == null || !currentUser.isRoles()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        String formMode = request.getParameter("formMode");
        String productIdStr = request.getParameter("productId");
        String productName = request.getParameter("productName");
        String priceStr = request.getParameter("price");
        String stockStr = request.getParameter("stock");
        String imageUrl = request.getParameter("imageUrl");
        String description = request.getParameter("description");
        String categoryIdStr = request.getParameter("categoryId");

        try {
            double price = Double.parseDouble(priceStr);
            int stock = Integer.parseInt(stockStr);
            int categoryId = Integer.parseInt(categoryIdStr);

            Product product = new Product();
            product.setProductName(productName);
            product.setPrice(price);
            product.setStock(stock);
            product.setImageUrl(imageUrl);
            product.setDescription(description);
            product.setCategoryId(categoryId);

            if ("update".equals(formMode) && productIdStr != null && !productIdStr.trim().isEmpty()) {
                int productId = Integer.parseInt(productIdStr.trim());
                product.setProductId(productId);
                String result = productBO.updateProduct(currentUser, product);
                if ("SUCCESS".equals(result)) {
                    session.setAttribute("ADMIN_SUCCESS_MSG", "Cập nhật sản phẩm #" + productId + " thành công!");
                } else {
                    session.setAttribute("ADMIN_ERROR_MSG", result);
                }
            } else {
                String result = productBO.addProduct(currentUser, product);
                if ("SUCCESS".equals(result)) {
                    session.setAttribute("ADMIN_SUCCESS_MSG", "Thêm mới sản phẩm '" + product.getProductName() + "' thành công!");
                } else {
                    session.setAttribute("ADMIN_ERROR_MSG", result);
                }
            }
        } catch (NumberFormatException e) {
            session.setAttribute("ADMIN_ERROR_MSG", "Dữ liệu Giá bán, Tồn kho hoặc Danh mục phải là số hợp lệ!");
        }

        // Luồng nạp dữ liệu chuẩn: Điều hướng về AdminProductServlet để làm mới lưới sản phẩm
        response.sendRedirect("AdminProductServlet");
    }
}
