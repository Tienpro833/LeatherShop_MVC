package controller;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.bean.CartItem;
import model.bo.CartBO;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CartBO cartBO = new CartBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @SuppressWarnings("unchecked")
    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("CART_SESSION");
        if (cart == null) {
            cart = new LinkedHashMap<>();
            session.setAttribute("CART_SESSION", cart);
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "view";
        }

        try {
            if ("add".equals(action)) {
                int productId = Integer.parseInt(request.getParameter("id"));
                int quantity = 1;
                if (request.getParameter("quantity") != null) {
                    quantity = Integer.parseInt(request.getParameter("quantity"));
                }
                String msg = cartBO.addToCart(cart, productId, quantity);
                if (!"SUCCESS".equals(msg)) {
                    request.setAttribute("CART_MSG", msg);
                }
            } else if ("update".equals(action)) {
                int productId = Integer.parseInt(request.getParameter("id"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                String msg = cartBO.updateQuantity(cart, productId, quantity);
                if (!"SUCCESS".equals(msg)) {
                    request.setAttribute("CART_MSG", msg);
                }
            } else if ("remove".equals(action)) {
                int productId = Integer.parseInt(request.getParameter("id"));
                cartBO.removeFromCart(cart, productId);
            }
        } catch (NumberFormatException e) {
            
        }

        double totalAmount = cartBO.calculateTotal(cart);
        request.setAttribute("TOTAL_AMOUNT", totalAmount);

        RequestDispatcher rd = request.getRequestDispatcher("cart.jsp");
        rd.forward(request, response);
    }
}
