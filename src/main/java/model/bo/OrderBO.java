package model.bo;

import java.util.List;
import java.util.Map;
import model.bean.CartItem;
import model.bean.Order;
import model.bean.OrderDetail;
import model.bean.User;
import model.dao.OrderDAO;

public class OrderBO {
    private OrderDAO orderDAO = new OrderDAO();
    private CartBO cartBO = new CartBO();

    public String placeOrder(User user, Map<Integer, CartItem> cart, String shippingAddress) {
        if (user == null) {
            return "Vui lòng đăng nhập để đặt hàng!";
        }
        if (cart == null || cart.isEmpty()) {
            return "Giỏ hàng đang trống, không thể đặt hàng!";
        }
        if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
            return "Vui lòng nhập đầy đủ địa chỉ giao hàng!";
        }

        double totalAmount = cartBO.calculateTotal(cart);
        Order order = new Order();
        order.setUsername(user.getUsername());
        order.setTotalAmount(totalAmount);
        order.setShippingAddress(shippingAddress.trim());

        boolean isCreated = orderDAO.createOrder(order, cart);
        if (isCreated) {
            return "SUCCESS";
        } else {
            return "Đặt hàng thất bại (có thể do sản phẩm vừa hết hàng). Vui lòng kiểm tra lại giỏ hàng!";
        }
    }

    public List<Order> getUserOrders(String username) {
        return orderDAO.getOrdersByUsername(username);
    }

    public List<OrderDetail> getOrderDetails(int orderId) {
        return orderDAO.getOrderDetailsByOrderId(orderId);
    }
}
