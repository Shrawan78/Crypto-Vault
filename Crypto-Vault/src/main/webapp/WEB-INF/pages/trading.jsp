<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CryptoVault - Trading Platform</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600;700&display=swap">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/header.css" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/trading.css" />
</head>
<body>
    <!-- Back Button -->
    <a href="${pageContext.request.contextPath}/logout" class="back-button">
        <i class="fas fa-arrow-left"></i> Logout
    </a>

    <!-- Header Section -->
    <div id="header">
      <header class="header">
        <h1 class="logo">
          <a href="${pageContext.request.contextPath}/home">
          Crypto Vault
          </a>
        </h1>
        <ul class="main-nav">
          <li><a href="${pageContext.request.contextPath}/trading">Dashboard</a></li>
          <li><a href="${pageContext.request.contextPath}/home">Home</a></li>
          <li><a href="${pageContext.request.contextPath}/about">About</a></li>
          <li><a href="${pageContext.request.contextPath}/contact">Contact</a></li>
          <li class="auth-button"><a href="${pageContext.request.contextPath}/login">Login</a></li>
          <li class="auth-button signup"><a href="${pageContext.request.contextPath}/register">Register</a></li>
        </ul>
      </header>
    </div>
    
    <!-- Main Content -->
    <div class="container">
        <h1 class="text-center mb-4 neon-heading">CryptoVault Trading Section</h1>

        <!-- User Information -->
        <div class="user-info d-flex justify-content-between align-items-center glass-card">
            <div>
                <h3>Welcome, ${userName}</h3>
                <p class="mb-0">Current Balance: <fmt:formatNumber value="${balance}" type="currency" currencySymbol="$"/></p>
            </div>
            <div>
                <button class="btn btn-outline-light" data-bs-toggle="modal" data-bs-target="#transactionHistoryModal">
                    Transaction History
                </button>
            </div>
        </div>

        <!-- Messages -->
        <c:if test="${not empty message}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${message}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- Search Form -->
        <div class="search-container glass-card mb-4 p-3">
            <form action="${pageContext.request.contextPath}/trading" method="get" class="d-flex">
                <input type="text" name="search" class="form-control me-2" placeholder="Search cryptocurrencies..." value="${searchTerm}">
                <button type="submit" class="btn btn-primary">Search</button>
            </form>
        </div>

        <!-- Show search results or all cryptos message -->
        <c:if test="${not empty searchTerm}">
            <div class="alert alert-info">
                Showing results for: "${searchTerm}" 
                <a href="${pageContext.request.contextPath}/trading" class="btn btn-sm btn-outline-secondary ms-2">Clear Search</a>
            </div>
        </c:if>

        <!-- Crypto Grid -->
        <div class="row">
            <c:forEach var="crypto" items="${cryptoList}">
                <div class="col-md-4">
                    <div class="card crypto-card glass-card">
                        <div class="card-header">${crypto.cryptoName}</div>
                        <div class="card-body">
                            <h5 class="card-title">
                                <fmt:formatNumber value="${crypto.cryptoPrice}" type="currency" currencySymbol="$"/>
                            </h5>
                            <div class="d-grid gap-2">
                                <button class="btn btn-success" data-bs-toggle="modal" data-bs-target="#buyModal${crypto.cryptoId}">Buy</button>
                                <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#sellModal${crypto.cryptoId}">Sell</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Buy Modal -->
                <div class="modal fade" id="buyModal${crypto.cryptoId}" tabindex="-1">
                    <div class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">Buy ${crypto.cryptoName}</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                <form action="trading" method="post">
                                    <input type="hidden" name="action" value="buy">
                                    <input type="hidden" name="cryptoId" value="${crypto.cryptoId}">
                                    <div class="mb-3">
                                        <label for="buyAmount${crypto.cryptoId}" class="form-label">Amount to Buy</label>
                                        <input type="number" class="form-control" id="buyAmount${crypto.cryptoId}" name="amount" min="0.0001" step="0.0001" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Current Price</label>
                                        <div class="input-group">
                                            <span class="input-group-text">$</span>
                                            <input type="text" class="form-control" value="${crypto.cryptoPrice}" readonly>
                                        </div>
                                    </div>
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-success">Confirm Purchase</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Sell Modal -->
                <div class="modal fade" id="sellModal${crypto.cryptoId}" tabindex="-1">
                    <div class="modal-dialog">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title">Sell ${crypto.cryptoName}</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                <form action="trading" method="post">
                                    <input type="hidden" name="action" value="sell">
                                    <input type="hidden" name="cryptoId" value="${crypto.cryptoId}">
                                    <div class="mb-3">
                                        <label for="sellAmount${crypto.cryptoId}" class="form-label">Amount to Sell</label>
                                        <input type="number" class="form-control" id="sellAmount${crypto.cryptoId}" name="amount" min="0.0001" step="0.0001" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Current Price</label>
                                        <div class="input-group">
                                            <span class="input-group-text">$</span>
                                            <input type="text" class="form-control" value="${crypto.cryptoPrice}" readonly>
                                        </div>
                                    </div>
                                    <div class="d-grid">
                                        <button type="submit" class="btn btn-danger">Confirm Sale</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <!-- Transaction History Modal -->
    <div class="modal fade" id="transactionHistoryModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Transaction History</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <c:choose>
                        <c:when test="${empty transactions}">
                            <p class="text-center">No transactions yet.</p>
                        </c:when>
                        <c:otherwise>
                            <table class="table table-dark table-striped glass-card">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Type</th>
                                        <th>Cryptocurrency</th>
                                        <th>Amount</th>
                                        <th>Price</th>
                                        <th>Total Value</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="transaction" items="${transactions}">
                                        <tr class="${transaction.transactionType == 'BUY' ? 'table-success' : 'table-danger'}">
                                            <td>${transaction.transactionId}</td>
                                            <td><strong>${transaction.transactionType}</strong></td>
                                            <td>${transaction.cryptoName}</td>
                                            <td>${transaction.transactionAmount}</td>
                                            <td><fmt:formatNumber value="${transaction.cryptoPrice}" type="currency" currencySymbol="$"/></td>
                                            <td><fmt:formatNumber value="${transaction.totalValue}" type="currency" currencySymbol="$"/></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
</body>
</html>