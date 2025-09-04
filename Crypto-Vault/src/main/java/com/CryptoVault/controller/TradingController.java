package com.CryptoVault.controller;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import com.CryptoVault.model.CryptoModel;
import com.CryptoVault.service.CryptoService;
import com.CryptoVault.service.TransactionService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/trading")
public class TradingController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Default wallet ID and balance for Aakash
    private static final int WALLET_ID = 1;
    private static final String USER_NAME = "Aakash";
    private static final double INITIAL_BALANCE = 1000000.0; // 1 million dollars
    
    private CryptoService cryptoService;
    private TransactionService transactionService;
    
    @Override
    public void init() {
        cryptoService = new CryptoService();
        transactionService = new TransactionService();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Check if search parameter exists
        String searchTerm = request.getParameter("search");
        List<CryptoModel> cryptoList;
        
        if (searchTerm != null && !searchTerm.trim().isEmpty()) {
            // Search for cryptocurrencies
            cryptoList = cryptoService.searchCryptos(searchTerm);
            request.setAttribute("searchTerm", searchTerm); // Keep the search term for displaying in the form
        } else {
            // Get all cryptocurrencies from the database using the service
            cryptoList = cryptoService.getAllCryptos();
        }
        
        // Get transaction history
        List<Map<String, Object>> transactions = transactionService.getTransactionHistory(WALLET_ID);
        
        // Set attributes to be used in the JSP
        request.setAttribute("cryptoList", cryptoList);
        request.setAttribute("userName", USER_NAME);
        request.setAttribute("transactions", transactions);
        
        // Create or get session and set the balance
        HttpSession session = request.getSession();
        if (session.getAttribute("balance") == null) {
            session.setAttribute("balance", INITIAL_BALANCE);
        }
        
        // Forward to the trading JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/pages/trading.jsp");
        dispatcher.forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("buy".equals(action) || "sell".equals(action)) {
            // Get parameters from the request
            int cryptoId = Integer.parseInt(request.getParameter("cryptoId"));
            double amount = Double.parseDouble(request.getParameter("amount"));
            
            // Get crypto details using the service
            CryptoModel crypto = cryptoService.getCryptoById(cryptoId);
            
            // Get current balance from session
            HttpSession session = request.getSession();
            double currentBalance = (Double) session.getAttribute("balance");
            
            boolean transactionSuccess = false;
            
            if ("buy".equals(action)) {
                // Calculate total cost
                double totalCost = amount * crypto.getCryptoPrice();
                
                // Check if user has enough balance
                if (currentBalance >= totalCost) {
                    // Record transaction using the service
                    transactionSuccess = transactionService.recordTransaction("BUY", amount, WALLET_ID, cryptoId);
                    
                    if (transactionSuccess) {
                        // Update user's balance
                        double newBalance = currentBalance - totalCost;
                        session.setAttribute("balance", newBalance);
                        request.setAttribute("message", "Successfully bought " + amount + " " + crypto.getCryptoName());
                    } else {
                        request.setAttribute("error", "Transaction failed. Please try again.");
                    }
                } else {
                    request.setAttribute("error", "Insufficient balance to make this purchase.");
                }
            } else if ("sell".equals(action)) {
                // For selling, we assume the user has the crypto (in a real app, you'd check this)
                double totalValue = amount * crypto.getCryptoPrice();
                
                // Record transaction using the service
                transactionSuccess = transactionService.recordTransaction("SELL", amount, WALLET_ID, cryptoId);
                
                if (transactionSuccess) {
                    // Update user's balance
                    double newBalance = currentBalance + totalValue;
                    session.setAttribute("balance", newBalance);
                    request.setAttribute("message", "Successfully sold " + amount + " " + crypto.getCryptoName());
                } else {
                    request.setAttribute("error", "Transaction failed. Please try again.");
                }
            }
        }
        
        // After processing the transaction, redirect to the trading page
        doGet(request, response);
    }
}