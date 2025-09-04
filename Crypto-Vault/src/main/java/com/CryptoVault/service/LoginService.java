package com.CryptoVault.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.CryptoVault.config.DbConfig;
import com.CryptoVault.model.UserModel;
import com.CryptoVault.util.PasswordUtil;

public class LoginService {

    private Connection dbConn;
    private boolean isConnectionError = false;

    public LoginService() {
        try {
            dbConn = DbConfig.getDbConnection();
        } catch (SQLException | ClassNotFoundException ex) {
            isConnectionError = true;
            ex.printStackTrace();
        }
    }

    public Boolean loginUser(UserModel userModel) {
        if (isConnectionError) {
            return Boolean.FALSE;
        }

        String query = "SELECT username, password FROM user WHERE username = ?";
        try (PreparedStatement stmt = dbConn.prepareStatement(query)) {
            stmt.setString(1, userModel.getUsername());
            ResultSet result = stmt.executeQuery();

            if (!result.next()) {
                return Boolean.FALSE; // Username not found
            }

            return validatePassword(result, userModel);
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return Boolean.FALSE;
    }

    private boolean validatePassword(ResultSet result, UserModel userModel) throws SQLException {
        String dbUsername = result.getString("username");
        String dbPassword = result.getString("password");

        String decryptedPassword = PasswordUtil.decrypt(dbPassword, dbUsername);

        if (decryptedPassword == null) {
            System.err.println("Decryption failed. Possibly incorrect key, corrupted data, or other error.");
            return false;
        }

        return decryptedPassword.equals(userModel.getPassword());
    }

    public Integer getRoleIdByUsername(String username) {
        String query = "SELECT role_id FROM user WHERE username = ?";
        try (PreparedStatement stmt = dbConn.prepareStatement(query)) {
            stmt.setString(1, username);
            ResultSet result = stmt.executeQuery();

            if (result.next()) {
                return result.getInt("role_id");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public Boolean checkUsernameExists(String username) {
        String query = "SELECT 1 FROM user WHERE username = ?";
        try (PreparedStatement stmt = dbConn.prepareStatement(query)) {
            stmt.setString(1, username);
            ResultSet result = stmt.executeQuery();

            return result.next();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }
}
