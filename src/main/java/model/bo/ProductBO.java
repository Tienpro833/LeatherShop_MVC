package model.bo;

import java.util.List;
import model.bean.Category;
import model.bean.Product;
import model.bean.User;
import model.dao.ProductDAO;

public class ProductBO {
    private ProductDAO productDAO = new ProductDAO();

    public List<Category> getAllCategories() {
        return productDAO.getAllCategories();
    }

    public List<Product> getAllProducts() {
        return productDAO.getAllProducts();
    }

    public List<Product> searchAndFilterProducts(String keyword, int categoryId) {
        String cleanKeyword = (keyword == null) ? "" : keyword.trim();
        int cleanCategoryId = (categoryId < 0) ? 0 : categoryId;
        return productDAO.searchAndFilterProducts(cleanKeyword, cleanCategoryId);
    }

    public Product getProductById(int productId) {
        if (productId <= 0) {
            return null;
        }
        return productDAO.getProductById(productId);
    }

    // Buổi 9 - Bảo mật phân quyền Lớp 2 (BO): Thêm mới sản phẩm
    public String addProduct(User currentUser, Product product) {
        if (currentUser == null || !currentUser.isRoles()) {
            return "Truy cập bị từ chối! Chỉ Admin mới có quyền thêm sản phẩm.";
        }
        String validationError = validateProductData(product);
        if (validationError != null) {
            return validationError;
        }

        boolean isInserted = productDAO.insertProduct(product);
        if (isInserted) {
            return "SUCCESS";
        }
        return "Thêm mới sản phẩm thất bại! Vui lòng kiểm tra lại dữ liệu.";
    }

    // Buổi 9 - Bảo mật phân quyền Lớp 2 (BO): Cập nhật sản phẩm
    public String updateProduct(User currentUser, Product product) {
        if (currentUser == null || !currentUser.isRoles()) {
            return "Truy cập bị từ chối! Chỉ Admin mới có quyền cập nhật sản phẩm.";
        }
        if (product == null || product.getProductId() <= 0) {
            return "Mã sản phẩm cần cập nhật không hợp lệ!";
        }
        String validationError = validateProductData(product);
        if (validationError != null) {
            return validationError;
        }

        boolean isUpdated = productDAO.updateProduct(product);
        if (isUpdated) {
            return "SUCCESS";
        }
        return "Cập nhật sản phẩm thất bại! Không tìm thấy sản phẩm hoặc lỗi kết nối CSDL.";
    }

    // Buổi 9 - Bảo mật phân quyền Lớp 2 (BO) + Xử lý ràng buộc khóa ngoại order_details an toàn
    public String deleteProduct(User currentUser, int productId) {
        if (currentUser == null || !currentUser.isRoles()) {
            return "Truy cập bị từ chối! Chỉ Admin mới có quyền xóa sản phẩm.";
        }
        if (productId <= 0) {
            return "Mã sản phẩm không hợp lệ!";
        }
        if (productDAO.isProductInOrderDetails(productId)) {
            return "Không thể xóa sản phẩm #" + productId + " vì sản phẩm này đã nằm trong lịch sử đơn hàng của khách! " +
                   "Gợi ý: Bạn có thể cập nhật tồn kho về 0 để ngừng bán.";
        }

        boolean isDeleted = productDAO.deleteProduct(productId);
        if (isDeleted) {
            return "SUCCESS";
        }
        return "Không thể xóa sản phẩm #" + productId + " (sản phẩm không tồn tại hoặc đang bị ràng buộc khóa ngoại).";
    }

    private String validateProductData(Product product) {
        if (product == null || product.getProductName() == null || product.getProductName().trim().isEmpty()) {
            return "Vui lòng nhập tên sản phẩm đồ da!";
        }
        if (product.getPrice() < 0) {
            return "Giá bán sản phẩm không được nhỏ hơn 0!";
        }
        if (product.getStock() < 0) {
            return "Số lượng tồn kho không được nhỏ hơn 0!";
        }
        if (product.getCategoryId() <= 0) {
            return "Vui lòng chọn danh mục hợp lệ cho sản phẩm!";
        }
        product.setProductName(product.getProductName().trim());
        String img = (product.getImageUrl() == null || product.getImageUrl().trim().isEmpty())
                ? "images/tui-cong-so.jpg"
                : product.getImageUrl().trim();
        product.setImageUrl(img);
        product.setDescription(product.getDescription() == null ? "" : product.getDescription().trim());
        return null;
    }
}
