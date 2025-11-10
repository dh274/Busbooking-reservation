package com.busticket.dao;

import com.busticket.config.DatabaseConfig;
import com.busticket.model.Route;
import com.busticket.model.Bus;

import java.sql.*;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class RouteDAO {
    
    public List<Route> searchRoutes(String source, String destination) {
        List<Route> routes = new ArrayList<>();
        String sql = "SELECT r.*, b.bus_name, b.bus_number, b.bus_type " +
                    "FROM routes r JOIN buses b ON r.bus_id = b.bus_id " +
                    "WHERE r.source = ? AND r.destination = ? AND r.is_active = TRUE";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, source);
            stmt.setString(2, destination);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Route route = new Route();
                    route.setRouteId(rs.getInt("route_id"));
                    route.setSource(rs.getString("source"));
                    route.setDestination(rs.getString("destination"));
                    route.setDepartureTime(rs.getTime("departure_time").toLocalTime());
                    route.setArrivalTime(rs.getTime("arrival_time").toLocalTime());
                    route.setFare(rs.getDouble("fare"));
                    route.setBusId(rs.getInt("bus_id"));
                    route.setActive(rs.getBoolean("is_active"));
                    routes.add(route);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return routes;
    }
    
    public Route getRouteById(int routeId) {
        String sql = "SELECT * FROM routes WHERE route_id = ? AND is_active = TRUE";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, routeId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Route route = new Route();
                    route.setRouteId(rs.getInt("route_id"));
                    route.setSource(rs.getString("source"));
                    route.setDestination(rs.getString("destination"));
                    route.setDepartureTime(rs.getTime("departure_time").toLocalTime());
                    route.setArrivalTime(rs.getTime("arrival_time").toLocalTime());
                    route.setFare(rs.getDouble("fare"));
                    route.setBusId(rs.getInt("bus_id"));
                    route.setActive(rs.getBoolean("is_active"));
                    return route;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public List<Route> getAllRoutes() {
        List<Route> routes = new ArrayList<>();
        String sql = "SELECT * FROM routes WHERE is_active = TRUE ORDER BY source, destination";
        
        try (Connection conn = DatabaseConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Route route = new Route();
                route.setRouteId(rs.getInt("route_id"));
                route.setSource(rs.getString("source"));
                route.setDestination(rs.getString("destination"));
                route.setDepartureTime(rs.getTime("departure_time").toLocalTime());
                route.setArrivalTime(rs.getTime("arrival_time").toLocalTime());
                route.setFare(rs.getDouble("fare"));
                route.setBusId(rs.getInt("bus_id"));
                route.setActive(rs.getBoolean("is_active"));
                routes.add(route);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return routes;
    }
}

