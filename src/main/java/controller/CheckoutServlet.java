package controller;

import java.io.IOException;
import java.util.Map;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.bean.CartItem;
import model.bean.User;
import model.bo.CartBO;
import model.bo.OrderBO;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderBO orderBO = new OrderBO();
    private CartBO cartBO = new CartBO();

    @SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("USER_SESSION") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART_SESSION");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("CartServlet");
            return;
        }

        request.setAttribute("TOTAL_AMOUNT", cartBO.calculateTotal(cart));
        RequestDispatcher rd = request.getRequestDispatcher("checkout.jsp");
        rd.forward(request, response);
    }

    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("USER_SESSION") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("USER_SESSION");
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART_SESSION");
        String shippingAddress = request.getParameter("shippingAddress");

        String result = orderBO.placeOrder(currentUser, cart, shippingAddress);
        if ("SUCCESS".equals(result)) {
            session.removeAttribute("CART_SESSION");
            session.setAttribute("ORDER_SUCCESS_MSG", "Đặt hàng thành công! Cảm ơn bạn đã mua đồ da tại LeatherShop MVC.");
            response.sendRedirect("OrderHistoryServlet");
        } else {
            request.setAttribute("ERROR_MSG", result);
            request.setAttribute("TOTAL_AMOUNT", cartBO.calculateTotal(cart));
            RequestDispatcher rd = request.getRequestDispatcher("checkout.jsp");
            rd.forward(request, response);
        }
    }
}
