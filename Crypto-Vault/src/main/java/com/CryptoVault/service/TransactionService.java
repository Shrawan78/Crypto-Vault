package com.CryptoVault.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.CryptoVault.config.DbConfig;

public class TransactionService {
    
    /**
     * Records a new transaction in the database
     * 
     * @param transactionType Type of transaction (BUY or SELL)
     * @param transactionAmount Amount of the transaction
     * @param walletId ID of the user's wallet
     * @param cryptoId ID of the cryptocurrency involved
     * @return true if the transaction was successful, false otherwise
     */
    public boolean recordTransaction(String transactionType, double transactionAmount, int walletId, int cryptoId) {
        String query = "INSERT INTO transaction (transaction_type, transaction_amount, wallet_id, crypto_id) VALUES (?, ?, ?, ?)";
        
        try (Connection connection = DbConfig.getDbConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            
            preparedStatement.setString(1, transactionType);
            preparedStatement.setDouble(2, transactionAmount);
            preparedStatement.setInt(3, walletId);
            preparedStatement.setInt(4, cryptoId);
            
            int rowsAffected = preparedStatement.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Retrieves transaction history for a specific wallet
     * 
     * @param walletId ID of the user's wallet
     * @return List of transaction history items as Maps
     */
    public List<Map<String, Object>> getTransactionHistory(int walletId) {
        List<Map<String, Object>> transactions = new ArrayList<>();
        String query = "SELECT t.transaction_id, t.transaction_type, t.transaction_amount, t.crypto_id, c.crypto_name, c.crypto_price " +
                      "FROM transaction t " +
                      "JOIN crypto c ON t.crypto_id = c.crypto_id " +
                      "WHERE t.wallet_id = ? " +
                      "ORDER BY t.transaction_id DESC";
        
        try (Connection connection = DbConfig.getDbConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            
            preparedStatement.setInt(1, walletId);
            
            try (ResultSet resultSet = preparedStatement.executeQuery()) {
                while (resultSet.next()) {
                    Map<String, Object> transaction = new HashMap<>();
                    transaction.put("transactionId", resultSet.getInt("transaction_id"));
                    transaction.put("transactionType", resultSet.getString("transaction_type"));
                    transaction.put("transactionAmount", resultSet.getDouble("transaction_amount"));
                    transaction.put("cryptoId", resultSet.getInt("crypto_id"));
                    transaction.put("cryptoName", resultSet.getString("crypto_name"));
                    transaction.put("cryptoPrice", resultSet.getDouble("crypto_price"));
                    
                    // Calculate total value of transaction
                    double totalValue = resultSet.getDouble("transaction_amount") * resultSet.getDouble("crypto_price");
                    transaction.put("totalValue", totalValue);
                    
                    transactions.add(transaction);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        
        return transactions;
    }
}