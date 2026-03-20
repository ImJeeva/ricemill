package com.ricemill.interceptor;

import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * AuthInterceptor — redirects to /login if the user has no active session.
 * Registered in dispatcher-servlet.xml for all URLs except /login and /static/.
 */
public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request,
                              HttpServletResponse response,
                              Object handler) throws Exception {

        String uri = request.getRequestURI();
        String ctx = request.getContextPath();

        // Allow login page and static assets through
        if (uri.equals(ctx + "/login") || uri.startsWith(ctx + "/static/")) {
            return true;
        }

        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("loggedInUser") != null) {
            return true; // authenticated — proceed
        }

        // Not logged in — redirect to login
        response.sendRedirect(ctx + "/login");
        return false;
    }
}
