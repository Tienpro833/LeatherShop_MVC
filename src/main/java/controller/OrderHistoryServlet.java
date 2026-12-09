package controller;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.bean.Order;
import model.bean.OrderDetail;
import model.bean.User;
import model.bo.OrderBO;

@WebServlet("/OrderHistoryServlet")
public class OrderHistoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderBO orderBO = new OrderBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("USER_SESSION") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("USER_SESSION");
        List<Order> orderList = orderBO.getUserOrders(currentUser.getUsername());

        Map<Integer, List<OrderDetail>> detailsMap = new HashMap<>();
        for (Order o : orderList) {
            detailsMap.put(o.getOrderId(), orderBO.getOrderDetails(o.getOrderId()));
        }

        request.setAttribute("ORDER_LIST", orderList);
        request.setAttribute("DETAILS_MAP", detailsMap);

        RequestDispatcher rd = request.getRequestDispatcher("order_history.jsp");
        rd.forward(request, response);
    }
}
