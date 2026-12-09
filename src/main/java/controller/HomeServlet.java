package controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.bean.Category;
import model.bean.Product;
import model.bo.ProductBO;

@WebServlet("/HomeServlet")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductBO productBO = new ProductBO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("keyword");
        if (keyword == null) {
            keyword = "";
        } else {
            keyword = keyword.trim();
        }

        int categoryId = 0;
        String categoryParam = request.getParameter("categoryId");
        if (categoryParam != null && !categoryParam.trim().isEmpty()) {
            try {
                categoryId = Integer.parseInt(categoryParam.trim());
            } catch (NumberFormatException e) {
                categoryId = 0;
            }
        }

        List<Category> categoryList = productBO.getAllCategories();
        List<Product> productList = productBO.searchAndFilterProducts(keyword, categoryId);

        request.setAttribute("CATEGORY_LIST", categoryList);
        request.setAttribute("PRODUCT_LIST", productList);
        request.setAttribute("SEARCH_KEYWORD", keyword);
        request.setAttribute("SELECTED_CATEGORY_ID", categoryId);

        RequestDispatcher rd = request.getRequestDispatcher("home.jsp");
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
