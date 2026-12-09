package model.bo;

import model.bean.User;
import model.dao.CheckLoginDAO;

public class CheckLoginBO {
    private CheckLoginDAO checkLoginDAO = new CheckLoginDAO();

    public User checkLogin(String username, String password) {
        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            return null;
        }
        return checkLoginDAO.checkLogin(username.trim(), password.trim());
    }
}
