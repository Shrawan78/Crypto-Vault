package com.CryptoVault.service;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import com.CryptoVault.config.DbConfig;
import com.CryptoVault.model.UserModel;
import com.CryptoVault.util.PasswordUtil;

public class UserManagementService {
    private Connection dbConn;
    private boolean isConnectionError = false;

    public UserManagementService() {
        try {
            dbConn = DbConfig.getDbConnection();
        } catch (Exception e) {
            isConnectionError = true;
            e.printStackTrace();
        }
    }

    public List<UserModel> getAllUsers() {
        List<UserModel> userList = new ArrayList<>();
        if (isConnectionError) return userList;

        String query = """
            SELECT u.user_id, u.username, u.first_name, u.last_name, u.email, u.phone_number,
            u.role_id, r.role_name
            FROM user u
            JOIN role r ON u.role_id = r.role_id
            """;

        try (PreparedStatement stmt = dbConn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                UserModel user = new UserModel(
                    rs.getInt("user_id"),
                    rs.getString("first_name"),
                    rs.getString("last_name"),
                    rs.getString("username"),
                    rs.getString("email"),
                    rs.getString("phone_number"),
                    rs.getInt("role_id"),
                    rs.getString("role_name")
                );
                userList.add(user);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return userList;
    }
    
    public UserModel getUserById(int userId) {
        if (isConnectionError) return null;
        
        String query = """
            SELECT u.user_id, u.username, u.first_name, u.last_name, u.email, u.phone_number,
            u.role_id, r.role_name
            FROM user u
            JOIN role r ON u.role_id = r.role_id
            WHERE u.user_id = ?
            """;
            
        try (PreparedStatement stmt = dbConn.prepareStatement(query)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new UserModel(
                        rs.getInt("user_id"),
                        rs.getString("first_name"),
                        rs.getString("last_name"),
                        rs.getString("username"),
                        rs.getString("email"),
                        rs.getString("phone_number"),
                        rs.getInt("role_id"),
                        rs.getString("role_name")
                    );
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public boolean createUser(String firstName, String lastName, String username, 
                              String email, String password, String phoneNumber, int roleId) {
        if (isConnectionError) return false;
        
        String query = """
            INSERT INTO user (first_name, last_name, username, email, password, phone_number, role_id)
            VALUES (?, ?, ?, ?, ?, ?, ?)
            """;
            
        try (PreparedStatement stmt = dbConn.prepareStatement(query)) {
            stmt.setString(1, firstName);
            stmt.setString(2, lastName);
            stmt.setString(3, username);
            stmt.setString(4, email);
            stmt.setString(5, PasswordUtil.encrypt(username, password)); // Using encryption instead of hashing
            stmt.setString(6, phoneNumber);
            stmt.setInt(7, roleId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateUser(int userId, String firstName, String lastName, String username, 
                              String email, String password, String phoneNumber, int roleId) {
        if (isConnectionError) return false;
        
        // If password is empty, don't update it
        boolean updatePassword = password != null && !password.trim().isEmpty();
        
        String query;
        if (updatePassword) {
            query = """
                UPDATE user SET first_name = ?, last_name = ?, username = ?, 
                email = ?, password = ?, phone_number = ?, role_id = ?
                WHERE user_id = ?
                """;
        } else {
            query = """
                UPDATE user SET first_name = ?, last_name = ?, username = ?, 
                email = ?, phone_number = ?, role_id = ?
                WHERE user_id = ?
                """;
        }
            
        try (PreparedStatement stmt = dbConn.prepareStatement(query)) {
            stmt.setString(1, firstName);
            stmt.setString(2, lastName);
            stmt.setString(3, username);
            stmt.setString(4, email);
            
            int paramIndex = 5;
            if (updatePassword) {
                stmt.setString(paramIndex++, PasswordUtil.encrypt(username, password)); // Fixed to use encrypt method
            }
            
            stmt.setString(paramIndex++, phoneNumber);
            stmt.setInt(paramIndex++, roleId);
            stmt.setInt(paramIndex, userId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteUser(int userId) {
        if (isConnectionError) return false;
        
        String query = "DELETE FROM user WHERE user_id = ?";
            
        try (PreparedStatement stmt = dbConn.prepareStatement(query)) {
            stmt.setInt(1, userId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}