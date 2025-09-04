package com.CryptoVault.model;

public class TransactionModel {
    private int transactionId;
    private String transactionType; // "BUY" or "SELL"
    private double transactionAmount;
    private int walletId;
    private int cryptoId;
    private String cryptoName; // For display purposes
    private double cryptoPrice; // The price at transaction time
    private double cryptoQuantity; // Amount of crypto bought/sold

    // Default constructor
    public TransactionModel() {
    }

    // Constructor with all fields
    public TransactionModel(int transactionId, String transactionType, double transactionAmount, int walletId, int cryptoId, String cryptoName, double cryptoPrice, double cryptoQuantity) {
        this.transactionId = transactionId;
        this.transactionType = transactionType;
        this.transactionAmount = transactionAmount;
        this.walletId = walletId;
        this.cryptoId = cryptoId;
        this.cryptoName = cryptoName;
        this.cryptoPrice = cryptoPrice;
        this.cryptoQuantity = cryptoQuantity;
    }

    // Constructor without transactionId (for inserting new transactions where id is auto-generated)
    public TransactionModel(String transactionType, double transactionAmount, int walletId, int cryptoId, String cryptoName, double cryptoPrice, double cryptoQuantity) {
        this.transactionType = transactionType;
        this.transactionAmount = transactionAmount;
        this.walletId = walletId;
        this.cryptoId = cryptoId;
        this.cryptoName = cryptoName;
        this.cryptoPrice = cryptoPrice;
        this.cryptoQuantity = cryptoQuantity;
    }

    // Getter and Setter methods
    public int getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(int transactionId) {
        this.transactionId = transactionId;
    }

    public String getTransactionType() {
        return transactionType;
    }

    public void setTransactionType(String transactionType) {
        this.transactionType = transactionType;
    }

    public double getTransactionAmount() {
        return transactionAmount;
    }

    public void setTransactionAmount(double transactionAmount) {
        this.transactionAmount = transactionAmount;
    }

    public int getWalletId() {
        return walletId;
    }

    public void setWalletId(int walletId) {
        this.walletId = walletId;
    }

    public int getCryptoId() {
        return cryptoId;
    }

    public void setCryptoId(int cryptoId) {
        this.cryptoId = cryptoId;
    }

    public String getCryptoName() {
        return cryptoName;
    }

    public void setCryptoName(String cryptoName) {
        this.cryptoName = cryptoName;
    }

    public double getCryptoPrice() {
        return cryptoPrice;
    }

    public void setCryptoPrice(double cryptoPrice) {
        this.cryptoPrice = cryptoPrice;
    }

    public double getCryptoQuantity() {
        return cryptoQuantity;
    }

    public void setCryptoQuantity(double cryptoQuantity) {
        this.cryptoQuantity = cryptoQuantity;
    }
}