package dao;

import entity.User;
import utils.DBConnect;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    private static final String LOGIN_SQL =
            "SELECT * FROM Users WHERE Id=? AND Password=?";

    private static final String SELECT_ALL_SQL =
            "SELECT * FROM Users";

    private static final String SELECT_BY_ID_SQL =
            "SELECT * FROM Users WHERE Id=?";

    private static final String INSERT_SQL =
            "INSERT INTO Users (Id, Fullname, Email, Mobile, Password, Role, Gender, Birthday) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String UPDATE_SQL =
            "UPDATE Users SET Fullname=?, Email=?, Mobile=?, Password=?, Role=?, Gender=?, Birthday=? " +
                    "WHERE Id=?";

    private static final String DELETE_SQL =
            "DELETE FROM Users WHERE Id=?";

    public User login(String id, String password) {
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(LOGIN_SQL)) {

            ps.setString(1, id);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapUser(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<User> findAll() {
        List<User> list = new ArrayList<>();

        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ALL_SQL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapUser(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public User findById(String id) {
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_BY_ID_SQL)) {

            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapUser(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public void insert(User u) {
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT_SQL)) {

            ps.setString(1, u.getId());
            ps.setString(2, u.getFullname());
            ps.setString(3, u.getEmail());
            ps.setString(4, u.getMobile());
            ps.setString(5, u.getPassword());
            ps.setBoolean(6, Boolean.TRUE.equals(u.getRole()));

            if (u.getGender() == null) {
                ps.setNull(7, Types.BOOLEAN);
            } else {
                ps.setBoolean(7, u.getGender());
            }

            if (u.getBirthday() == null) {
                ps.setNull(8, Types.DATE);
            } else {
                ps.setDate(8, new Date(u.getBirthday().getTime()));
            }

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void update(User u) {
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE_SQL)) {

            ps.setString(1, u.getFullname());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getMobile());
            ps.setString(4, u.getPassword());
            ps.setBoolean(5, Boolean.TRUE.equals(u.getRole()));

            if (u.getGender() == null) {
                ps.setNull(6, Types.BOOLEAN);
            } else {
                ps.setBoolean(6, u.getGender());
            }

            if (u.getBirthday() == null) {
                ps.setNull(7, Types.DATE);
            } else {
                ps.setDate(7, new Date(u.getBirthday().getTime()));
            }

            ps.setString(8, u.getId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void delete(String id) {
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE_SQL)) {

            ps.setString(1, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private User mapUser(ResultSet rs) throws Exception {
        User u = new User();
        u.setId(rs.getString("Id"));
        u.setFullname(rs.getString("Fullname"));
        u.setEmail(rs.getString("Email"));
        u.setMobile(rs.getString("Mobile"));
        u.setPassword(rs.getString("Password"));
        u.setRole(rs.getBoolean("Role"));

        Date bd = rs.getDate("Birthday");
        if (bd != null) {
            u.setBirthday(new java.util.Date(bd.getTime()));
        }

        Object g = rs.getObject("Gender");
        u.setGender(g != null ? rs.getBoolean("Gender") : null);

        return u;
    }
}
