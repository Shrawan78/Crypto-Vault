package com.CryptoVault.model;

public class UserModel {
    private int userId; 
    private String firstName;
    private String lastName;
    private String username;
    private String email;
    private String password;
    private String phoneNumber;
    private int roleId;
    private String roleName;

    // Existing constructor
    public UserModel(String firstName, String lastName, String username, String email,
                    String password, String phoneNumber, int roleId) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.username = username;
        this.email = email;
        this.password = password;
        this.phoneNumber = phoneNumber;
        this.roleId = roleId;
    }

    // New constructor for user management
    public UserModel(int userId, String firstName, String lastName, String username,
                    String email, String phoneNumber, int roleId, String roleName) {
        this.userId = userId;
        this.firstName = firstName;
        this.lastName = lastName;
        this.username = username;
        this.email = email;
        this.phoneNumber = phoneNumber;
        this.roleId = roleId;
        this.roleName = roleName;
    }

    // Getters
    public int getUserId() { // Changed from getId to getUserId
        return userId;
    }

    public String getFirstName() {
        return firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public String getUsername() {
        return username;
    }

    public String getEmail() {
        return email;
    }

    public String getPassword() {
        return password;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public int getRoleId() {
        return roleId;
    }

    public String getRoleName() {
        return roleName;
    }

    // Setters
    public void setUserId(int userId) { // Changed from setId to setUserId
        this.userId = userId;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public void setRoleId(int roleId) {
        this.roleId = roleId;
    }

    public void setRoleName(String roleName) {
        this.roleName = roleName;
    }
    
    // For backward compatibility
    public int getId() {
        return userId;
    }
    
    public void setId(int id) {
        this.userId = id;
    }
}