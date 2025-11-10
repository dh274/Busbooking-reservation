package com.busticket.servlet;

import com.busticket.dao.RouteDAO;
import com.busticket.model.Route;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    private RouteDAO routeDAO = new RouteDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        
        if (source != null && destination != null && !source.isEmpty() && !destination.isEmpty()) {
            List<Route> routes = routeDAO.searchRoutes(source, destination);
            request.setAttribute("routes", routes);
            request.setAttribute("source", source);
            request.setAttribute("destination", destination);
        }
        
        request.getRequestDispatcher("/search.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}














