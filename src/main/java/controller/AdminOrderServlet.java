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

@WebServlet("/AdminOrderServlet")
public class AdminOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderBO orderBO = new OrderBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Chặn truy cập URL trực tiếp nếu chưa đăng nhập hoặc không phải Admin
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("USER_SESSION") : null;
        if (currentUser == null || !currentUser.isRoles()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        List<Order> orderList = orderBO.getAllOrders(currentUser);
        Map<Integer, List<OrderDetail>> detailsMap = new HashMap<>();
        for (Order o : orderList) {
            detailsMap.put(o.getOrderId(), orderBO.getOrderDetails(o.getOrderId()));
        }

        request.setAttribute("ORDER_LIST", orderList);
        request.setAttribute("DETAILS_MAP", detailsMap);

        RequestDispatcher rd = request.getRequestDispatcher("admin_orders.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("USER_SESSION") : null;
        if (currentUser == null || !currentUser.isRoles()) {
            response.sendRedirect("HomeServlet");
            return;
        }

        String orderIdStr = request.getParameter("orderId");
        String newStatus = request.getParameter("status");

        try {
            int orderId = Integer.parseInt(orderIdStr);
            String result = orderBO.changeOrderStatus(currentUser, orderId, newStatus);
            if ("SUCCESS".equals(result)) {
                session.setAttribute("ADMIN_ORDER_SUCCESS", "Đã cập nhật trạng thái đơn hàng #" + orderId + " sang '" + newStatus + "'!");
            } else {
                session.setAttribute("ADMIN_ORDER_ERROR", result);
            }
        } catch (NumberFormatException e) {
            session.setAttribute("ADMIN_ORDER_ERROR", "Mã đơn hàng không hợp lệ!");
        }

        response.sendRedirect("AdminOrderServlet");
    }
}
