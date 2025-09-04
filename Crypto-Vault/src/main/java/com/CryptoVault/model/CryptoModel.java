package com.CryptoVault.model;

public class CryptoModel {

    private int cryptoId;
    private String cryptoName;
    private double cryptoPrice;

    // Default constructor
    public CryptoModel() {
    }

    // Constructor with all fields
    public CryptoModel(int cryptoId, String cryptoName, double cryptoPrice) {
        this.cryptoId = cryptoId;
        this.cryptoName = cryptoName;
        this.cryptoPrice = cryptoPrice;
    }

    // Constructor without cryptoId (for inserting new crypto where id is auto-generated)
    public CryptoModel(String cryptoName, double cryptoPrice) {
        this.cryptoName = cryptoName;
        this.cryptoPrice = cryptoPrice;
    }

    // Getter and Setter methods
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
}
