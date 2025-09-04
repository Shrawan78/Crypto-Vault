package com.CryptoVault.model;

public class PortfolioModel {
    private int cryptoId;
    private String cryptoName;
    private double quantity;
    private double currentPrice;
    private double totalValue;

    public PortfolioModel(int cryptoId, String cryptoName, double quantity, double currentPrice) {
        this.cryptoId = cryptoId;
        this.cryptoName = cryptoName;
        this.quantity = quantity;
        this.currentPrice = currentPrice;
        this.totalValue = quantity * currentPrice;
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

    public double getQuantity() {
        return quantity;
    }

    public void setQuantity(double quantity) {
        this.quantity = quantity;
        this.totalValue = quantity * currentPrice;
    }

    public double getCurrentPrice() {
        return currentPrice;
    }

    public void setCurrentPrice(double currentPrice) {
        this.currentPrice = currentPrice;
        this.totalValue = quantity * currentPrice;
    }

    public double getTotalValue() {
        return totalValue;
    }
}