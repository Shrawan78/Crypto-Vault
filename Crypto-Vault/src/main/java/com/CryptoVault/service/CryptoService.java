package com.CryptoVault.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.CryptoVault.config.DbConfig;
import com.CryptoVault.model.CryptoModel;

public class CryptoService {
    
    /**
     * Retrieves all cryptocurrencies from the database
     * 
     * @return List of CryptoModel objects
     */
    public List<CryptoModel> getAllCryptos() {
        List<CryptoModel> cryptoList = new ArrayList<>();
        String query = "SELECT * FROM crypto";
        
        try (Connection connection = DbConfig.getDbConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query);
             ResultSet resultSet = preparedStatement.executeQuery()) {
            
            while (resultSet.next()) {
                CryptoModel crypto = new CryptoModel();
                crypto.setCryptoId(resultSet.getInt("crypto_id"));
                crypto.setCryptoName(resultSet.getString("crypto_name"));
                crypto.setCryptoPrice(resultSet.getDouble("crypto_price"));
                cryptoList.add(crypto);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        
        return cryptoList;
    }
    
    /**
     * Retrieves a cryptocurrency by its ID
     * 
     * @param cryptoId The ID of the cryptocurrency to retrieve
     * @return CryptoModel object if found, null otherwise
     */
    public CryptoModel getCryptoById(int cryptoId) {
        String query = "SELECT * FROM crypto WHERE crypto_id = ?";
        
        try (Connection connection = DbConfig.getDbConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            
            preparedStatement.setInt(1, cryptoId);
            
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                if (resultSet.next()) {
                    CryptoModel crypto = new CryptoModel();
                    crypto.setCryptoId(resultSet.getInt("crypto_id"));
                    crypto.setCryptoName(resultSet.getString("crypto_name"));
                    crypto.setCryptoPrice(resultSet.getDouble("crypto_price"));
                    return crypto;
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    public List<CryptoModel> searchCryptos(String searchTerm) {
        List<CryptoModel> results = new ArrayList<>();
        String query = "SELECT * FROM crypto WHERE crypto_name LIKE ? ORDER BY crypto_name";
        
        try (Connection connection = DbConfig.getDbConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            
            preparedStatement.setString(1, "%" + searchTerm + "%");
            
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    CryptoModel crypto = new CryptoModel();
                    crypto.setCryptoId(resultSet.getInt("crypto_id"));
                    crypto.setCryptoName(resultSet.getString("crypto_name"));
                    crypto.setCryptoPrice(resultSet.getDouble("crypto_price"));
                    results.add(crypto);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        
        return results;
    }
}