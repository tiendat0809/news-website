package dao;

import entity.Newsletter;
import utils.DBConnect;

import java.sql.*;
import java.util.*;

public class NewsletterDAO {

    // ===================== INSERT =====================
    public void insert(Newsletter n) {
        String sql = "INSERT INTO Newsletters (Email, Enabled) VALUES (?, ?)";

        try (Connection c = DBConnect.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, n.getEmail());
            ps.setBoolean(2, n.isEnabled());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===================== UPDATE =====================
    public void update(Newsletter n) {
        String sql = "UPDATE Newsletters SET Enabled = ? WHERE Email = ?";

        try (Connection c = DBConnect.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setBoolean(1, n.isEnabled());
            ps.setString(2, n.getEmail());
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===================== DELETE =====================
    public void delete(String email) {
        String sql = "DELETE FROM Newsletters WHERE Email = ?";

        try (Connection c = DBConnect.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===================== FIND BY EMAIL =====================
    public Newsletter findByEmail(String email) {
        String sql = "SELECT * FROM Newsletters WHERE Email = ?";

        try (Connection c = DBConnect.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Newsletter n = new Newsletter();
                n.setEmail(rs.getString("Email"));
                n.setEnabled(rs.getBoolean("Enabled"));
                return n;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // ===================== FIND ALL =====================
    public List<Newsletter> findAll() {
        List<Newsletter> list = new ArrayList<>();
        String sql = "SELECT * FROM Newsletters ORDER BY Email";

        try (Connection c = DBConnect.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Newsletter n = new Newsletter();
                n.setEmail(rs.getString("Email"));
                n.setEnabled(rs.getBoolean("Enabled"));
                list.add(n);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
