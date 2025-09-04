package com.CryptoVault.controller;

import java.io.IOException;

import com.CryptoVault.model.UserModel;
import com.CryptoVault.service.LoginService;
import com.CryptoVault.util.CookiesUtil;
import com.CryptoVault.util.SessionUtil;
import com.CryptoVault.util.RedirectionUtil;
import com.CryptoVault.util.ValidationUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = { "/login" })
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ValidationUtil validationUtil;
    private RedirectionUtil redirectionUtil;
    private LoginService loginService;

    @Override
    public void init() throws ServletException {
        this.validationUtil = new ValidationUtil();
        this.redirectionUtil = new RedirectionUtil();
        this.loginService = new LoginService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher(RedirectionUtil.loginUrl).forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        

        
        // Validate the input fields for null or empty values
        if (validationUtil.isNullOrEmpty(username) || validationUtil.isNullOrEmpty(password)) {
            redirectionUtil.setMsgAndRedirect(req, resp, "error", "Please fill all the fields!", RedirectionUtil.loginUrl);
            return;
        }

        UserModel userModel = new UserModel("", "", username, "", password, "", 0);

        // Perform login check
        Boolean loginStatus = loginService.loginUser(userModel);

        if (loginStatus != null && loginStatus) {  // If login status is true, proceed
            int roleId = getRoleIdFromDb(username); // Fetch roleId from the DB
            SessionUtil.setAttribute(req, "username", username);
            redirectUserBasedOnRole(resp, roleId, req); // Redirect based on the role
        } else {
            handleLoginFailure(req, resp, "User credential mismatch. Please try again!"); // If login fails
        }
    }


    private void handleLoginFailure(HttpServletRequest req, HttpServletResponse resp, String errorMessage)
            throws ServletException, IOException {
        req.setAttribute("error", errorMessage);
        req.getRequestDispatcher(RedirectionUtil.loginUrl).forward(req, resp);
    }

    private int getRoleIdFromDb(String username) {
        // Get role ID from DB by username
        return loginService.getRoleIdByUsername(username);
    }

    private void redirectUserBasedOnRole(HttpServletResponse resp, int roleId, HttpServletRequest req) throws IOException {
        if (roleId == 1) { // Admin
            CookiesUtil.addCookie(resp, "role", "admin", 5 * 30);  // Set role as admin in cookie for 5 minutes
            resp.sendRedirect(req.getContextPath() + "/dashboard"); // Redirect to dashboard
        } else if (roleId == 2) { // User
            CookiesUtil.addCookie(resp, "role", "user", 5 * 30);   // Set role as user in cookie for 5 minutes
            resp.sendRedirect(req.getContextPath() + "/home"); // Redirect to home
        }
    }
}
