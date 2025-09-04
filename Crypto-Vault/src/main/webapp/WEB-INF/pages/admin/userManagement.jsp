<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.CryptoVault.model.UserModel" %>

<%
@SuppressWarnings("unchecked")
List<UserModel> userList = (List<UserModel>) request.getAttribute("userList");
String message = (String) request.getAttribute("message");
if (message == null) {
    message = (String) session.getAttribute("message");
    if (message != null) {
        session.removeAttribute("message");
    }
}
UserModel selectedUser = (UserModel) request.getAttribute("selectedUser");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin/userManagement.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="dashboard">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="profile">
                <img src="${pageContext.request.contextPath}/resources/images/admin/author.png" alt="User" class="avatar" />
                <h2>Admin</h2>
                <p>admin@cryptovault.com</p>
            </div>
            <nav class="nav-links">
                <a href="${pageContext.request.contextPath}/dashboard"><i class="icon fas fa-users"></i>Dashboard</a>
                <a href="${pageContext.request.contextPath}/users"><i class="icon fas fa-users"></i>Users</a>
                <a href="#"><i class="icon fas fa-credit-card"></i>Transactions</a>
                <a href="#"><i class="icon fas fa-chart-bar"></i>Reports</a>
                <a href="#"><i class="icon fas fa-cog"></i>Settings</a>
            </nav>
        </aside>

        <!-- Main Content Area -->
        <div class="main-content">
            <div class="header">
                <h1>User Management</h1>
            </div>

            <% if (message != null) { %>
            <div class="message <%= message.startsWith("Error") ? "error" : "success" %>">
                <%= message %>
            </div>
            <% } %>
            <div class="table-container">
                <table class="user-table">
                    <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Full Name</th>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Role</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (userList != null && !userList.isEmpty()) {
                            int index = 1;
                            for (UserModel user : userList) { 
                                String rowClass = (selectedUser != null && selectedUser.getUserId() == user.getUserId()) ? "selected" : "";
                            %>
                                <tr class="<%= rowClass %>">
                                    <td><%= index++ %></td>
                                    <td><%= user.getFirstName() %> <%= user.getLastName() %></td>
                                    <td><%= user.getUsername() %></td>
                                    <td><%= user.getEmail() %></td>
                                    <td><%= user.getPhoneNumber() %></td>
                                    <td><%= user.getRoleName() %></td>
                                    <td class="action-cell">
                                        <a href="${pageContext.request.contextPath}/users?userId=<%= user.getUserId() %>" class="select-btn">Select</a>
                                    </td>
                                </tr>
                            <% }
                        } else { %>
                            <tr>
                                <td colspan="7">No users found.</td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <div class="form-container">
                <form id="userForm" action="users" method="post">
                    <input type="hidden" id="userId" name="userId" value="<%= selectedUser != null ? selectedUser.getUserId() : "" %>">

                    <div class="form-row">
                        <div class="form-group">
                            <label for="firstName">First Name</label>
                            <input type="text" id="firstName" name="firstName" value="<%= selectedUser != null ? selectedUser.getFirstName() : "" %>" required>
                        </div>
                        <div class="form-group">
                            <label for="lastName">Last Name</label>
                            <input type="text" id="lastName" name="lastName" value="<%= selectedUser != null ? selectedUser.getLastName() : "" %>" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="username">Username</label>
                            <input type="text" id="username" name="username" value="<%= selectedUser != null ? selectedUser.getUsername() : "" %>" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" value="<%= selectedUser != null ? selectedUser.getEmail() : "" %>" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="phoneNumber">Phone Number</label>
                            <input type="text" id="phoneNumber" name="phoneNumber" value="<%= selectedUser != null ? selectedUser.getPhoneNumber() : "" %>" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" <%= selectedUser == null ? "required" : "" %> placeholder="<%= selectedUser != null ? "Leave blank to keep current password" : "Enter password" %>">
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="roleId">Role</label>
                            <select id="roleId" name="roleId" required>
                                <option value="1" <%= selectedUser != null && selectedUser.getRoleId() == 1 ? "selected" : "" %>>Admin</option>
                                <option value="2" <%= selectedUser != null && selectedUser.getRoleId() == 2 ? "selected" : "" %>>User</option>
                            </select>
                        </div>
                    </div>

                    <div class="btn-container">
                        <input type="submit" name="action" value="create" class="action-btn create-btn" />
                        <input type="submit" name="action" value="update" class="action-btn update-btn" <%= selectedUser == null ? "disabled" : "" %> />
                        <input type="submit" name="action" value="delete" class="action-btn delete-btn" <%= selectedUser == null ? "disabled" : "" %> onclick="return confirm('Are you sure you want to delete this user?');" />
                        <a href="${pageContext.request.contextPath}/users" class="action-btn clear-btn">Clear</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- JavaScript only for animations and UI enhancements -->
    <script>
        // Add subtle animations for form feedback
        document.addEventListener('DOMContentLoaded', function() {
            // Highlight message notification with fade effect
            const message = document.querySelector('.message');
            if (message) {
                message.style.opacity = '0';
                setTimeout(() => {
                    message.style.transition = 'opacity 0.5s ease-in-out';
                    message.style.opacity = '1';
                }, 100);
                
                // Auto-hide message after 5 seconds
                setTimeout(() => {
                    message.style.opacity = '0';
                    setTimeout(() => {
                        message.style.display = 'none';
                    }, 500);
                }, 5000);
            }
            
            // Add hover effect to table rows
            const tableRows = document.querySelectorAll('.user-table tbody tr');
            tableRows.forEach(row => {
                row.addEventListener('mouseover', function() {
                    this.style.transition = 'background-color 0.3s ease';
                });
            });
        });
    </script>
</body>
</html>