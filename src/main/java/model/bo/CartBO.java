package model.bo;

import java.util.Map;
import model.bean.CartItem;
import model.bean.Product;

public class CartBO {
    private ProductBO productBO = new ProductBO();

    public String addToCart(Map<Integer, CartItem> cart, int productId, int quantity) {
        if (quantity <= 0) {
            quantity = 1;
        }
        Product product = productBO.getProductById(productId);
        if (product == null) {
            return "Sản phẩm không tồn tại!";
        }
        if (product.getStock() <= 0) {
            return "Sản phẩm '" + product.getProductName() + "' đã hết hàng!";
        }

        if (cart.containsKey(productId)) {
            CartItem existingItem = cart.get(productId);
            int newQuantity = existingItem.getQuantity() + quantity;
            if (newQuantity > product.getStock()) {
                existingItem.setQuantity(product.getStock());
                return "Số lượng vượt quá tồn kho! Đã tự động chỉnh về tối đa " + product.getStock() + " sản phẩm.";
            }
            existingItem.setQuantity(newQuantity);
        } else {
            if (quantity > product.getStock()) {
                quantity = product.getStock();
            }
            cart.put(productId, new CartItem(product, quantity));
        }
        return "SUCCESS";
    }

    public String updateQuantity(Map<Integer, CartItem> cart, int productId, int quantity) {
        if (!cart.containsKey(productId)) {
            return "Không tìm thấy sản phẩm trong giỏ!";
        }
        if (quantity <= 0) {
            cart.remove(productId);
            return "SUCCESS";
        }

        Product product = productBO.getProductById(productId);
        if (product == null) {
            cart.remove(productId);
            return "Sản phẩm không còn tồn tại!";
        }
        if (quantity > product.getStock()) {
            cart.get(productId).setQuantity(product.getStock());
            return "Kho chỉ còn " + product.getStock() + " sản phẩm!";
        }

        cart.get(productId).setQuantity(quantity);
        return "SUCCESS";
    }

    public void removeFromCart(Map<Integer, CartItem> cart, int productId) {
        if (cart != null) {
            cart.remove(productId);
        }
    }

    public double calculateTotal(Map<Integer, CartItem> cart) {
        double total = 0;
        if (cart != null) {
            for (CartItem item : cart.values()) {
                total += item.getSubtotal();
            }
        }
        return total;
    }
}
