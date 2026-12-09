package controller;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.bean.Product;
import model.bo.ProductBO;

// Buổi 6 - Chansina: Trang chi tiết sản phẩm (home.jsp gọi: ProductDetailServlet?id=...)
@WebServlet("/ProductDetailServlet")
public class ProductDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductBO productBO = new ProductBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        int productId = 0;
        try {
            productId = Integer.parseInt(request.getParameter("id"));
        } catch (NumberFormatException e) {
            productId = 0; // thiếu hoặc sai tham số id -> xử lý ở bước kiểm tra bên dưới
        }

        Product product = productBO.getProductById(productId);
        if (product == null) {
            // id không hợp lệ hoặc sản phẩm không tồn tại -> quay về trang chủ
            response.sendRedirect("HomeServlet");
            return;
        }

        request.setAttribute("PRODUCT", product);
        RequestDispatcher rd = request.getRequestDispatcher("product_detail.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
