package com.payroll.filter;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String uri = httpRequest.getRequestURI();
        
        // Allow public pages, assets, servlets and login interfaces
        boolean isStaticAsset = uri.contains("/css/") || uri.contains("/js/") || uri.contains("/images/") || uri.contains("/fonts/");
        boolean isLoginRequest = uri.endsWith("login.jsp") || uri.endsWith("/login") || uri.endsWith("/logout");
        
        boolean loggedIn = (session != null && session.getAttribute("user") != null);
        String role = loggedIn ? (String) session.getAttribute("role") : null;

        if (isStaticAsset || isLoginRequest) {
            chain.doFilter(request, response);
            return;
        }

        // Admin page restriction
        if (uri.contains("/admin/")) {
            if (loggedIn && "admin".equals(role)) {
                chain.doFilter(request, response);
            } else {
                httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin/login.jsp");
            }
            return;
        }

        // Employee page restriction
        if (uri.contains("/employee/")) {
            if (loggedIn && "employee".equals(role)) {
                chain.doFilter(request, response);
            } else {
                httpResponse.sendRedirect(httpRequest.getContextPath() + "/employee/login.jsp");
            }
            return;
        }

        // Default routing for root context redirects to login
        if (uri.endsWith("/") || uri.endsWith("index.jsp")) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/admin/login.jsp");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
