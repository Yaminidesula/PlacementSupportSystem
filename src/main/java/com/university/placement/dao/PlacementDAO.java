package com.university.placement.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.university.placement.model.Placement;

public class PlacementDAO {
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/placement_portal_new";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "2005";

    static {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); } 
        catch (ClassNotFoundException e) { e.printStackTrace(); }
    }

    public boolean addPlacement(Placement p) {
        String sql = "INSERT INTO placements(company, position, eligibility, location, ctc, tasks, type, date, company_info, recruiter_id) VALUES(?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, p.getCompany());
            ps.setString(2, p.getPosition());
            ps.setString(3, p.getEligibility());
            ps.setString(4, p.getLocation());
            ps.setString(5, p.getCtc());
            ps.setString(6, p.getTasks());
            ps.setString(7, p.getType());
            if(p.getDate() != null) ps.setDate(8, new java.sql.Date(p.getDate().getTime()));
            else ps.setDate(8, null);
            ps.setString(9, p.getCompanyInfo());
            ps.setInt(10, p.getRecruiterId());

            return ps.executeUpdate() > 0;
        } catch(Exception e) { e.printStackTrace(); }
        return false;
    }

    public List<Placement> getAllPlacements() {
        List<Placement> list = new ArrayList<>();
        String sql = "SELECT * FROM placements ORDER BY date DESC";
        try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS);
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while(rs.next()) {
                Placement p = new Placement();
                p.setId(rs.getInt("id"));
                p.setCompany(rs.getString("company"));
                p.setPosition(rs.getString("position"));
                p.setEligibility(rs.getString("eligibility"));
                p.setLocation(rs.getString("location"));
                p.setCtc(rs.getString("ctc"));
                p.setTasks(rs.getString("tasks"));
                p.setType(rs.getString("type"));
                p.setDate(rs.getDate("date"));
                p.setCompanyInfo(rs.getString("company_info"));
                p.setRecruiterId(rs.getInt("recruiter_id"));
                list.add(p);
            }
        } catch(Exception e){ e.printStackTrace(); }
        return list;
    }
}
