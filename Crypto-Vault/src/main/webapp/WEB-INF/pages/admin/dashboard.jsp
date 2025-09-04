<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>CryptoVault Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <!-- Add Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Add Chart.js -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>
    <!-- Link to external CSS file -->
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/admin/dashboard.css" />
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
                <a href="${pageContext.request.contextPath}/dashboard"><i class="icon fas fa-home"></i>Dashboard</a>
                <a href="${pageContext.request.contextPath}/users"><i class="icon fas fa-users"></i>Users</a>
                <a href="#"><i class="icon fas fa-credit-card"></i>Transactions</a>
                <a href="#"><i class="icon fas fa-chart-bar"></i>Reports</a>
                <a href="#"><i class="icon fas fa-cog"></i>Settings</a>
            </nav>
        </aside>

        <!-- Main Content -->
        <main class="main-content">
            <header class="main-header">
                <h1>CryptoVault Admin</h1>
                <button class="logout" onclick="window.location.href='${pageContext.request.contextPath}/logout'">
 				 	<i class="fas fa-sign-out-alt"></i> Logout
				</button>
            </header>

            <section class="cards">
                <div class="card neon-glow">
                    <h3><i class="fas fa-dollar-sign"></i> Earnings</h3>
                    <p>$12,480</p>
                </div>
                <div class="card neon-glow">
                    <h3><i class="fas fa-wallet"></i> Active Wallets</h3>
                    <p>1,259</p>
                </div>
                <div class="card neon-glow">
                    <h3><i class="fas fa-exchange-alt"></i> Transactions</h3>
                    <p>8,430</p>
                </div>
                <div class="card neon-glow">
                    <h3><i class="fas fa-chart-line"></i> Revenue</h3>
                    <p>$845K</p>
                </div>
            </section>

            <section class="charts">
                <div class="chart-card neon-glow">
                    <h3 class="chart-title"><i class="fas fa-chart-line"></i> Crypto Performance (Last 30 Days)</h3>
                    <div class="chart-container">
                        <canvas id="cryptoChart"></canvas>
                    </div>
                </div>
                <div class="chart-card neon-glow">
                    <h3 class="chart-title"><i class="fas fa-chart-pie"></i> Wallet Distribution</h3>
                    <div class="chart-container">
                        <canvas id="walletChart"></canvas>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <script>
    document.addEventListener("DOMContentLoaded", () => {
        // Card hover effects
        document.querySelectorAll(".card, .chart-card").forEach(card => {
            card.addEventListener("mouseover", () => {
                card.classList.add("active");
            });
            card.addEventListener("mouseleave", () => {
                card.classList.remove("active");
            });
        });
        
        // Line Chart - Crypto Performance
        const cryptoCtx = document.getElementById('cryptoChart').getContext('2d');
        const cryptoChart = new Chart(cryptoCtx, {
            type: 'line',
            data: {
                labels: ['Apr 18', 'Apr 23', 'Apr 28', 'May 3', 'May 8', 'May 13', 'May 18'],
                datasets: [
                    {
                        label: 'Bitcoin',
                        data: [42500, 44200, 43100, 46500, 48200, 47300, 49800],
                        borderColor: '#3b82f6',
                        backgroundColor: 'rgba(59, 130, 246, 0.1)',
                        borderWidth: 2,
                        tension: 0.4,
                        fill: true
                    },
                    {
                        label: 'Ethereum',
                        data: [2950, 3120, 3080, 3350, 3210, 3480, 3650],
                        borderColor: '#10b981',
                        backgroundColor: 'rgba(16, 185, 129, 0.1)',
                        borderWidth: 2,
                        tension: 0.4,
                        fill: true
                    },
                    {
                        label: 'Solana',
                        data: [138, 147, 142, 156, 171, 165, 182],
                        borderColor: '#8b5cf6',
                        backgroundColor: 'rgba(139, 92, 246, 0.1)',
                        borderWidth: 2,
                        tension: 0.4,
                        fill: true
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'top',
                        labels: {
                            color: '#e2e8f0'
                        }
                    },
                    tooltip: {
                        mode: 'index',
                        intersect: false
                    }
                },
                scales: {
                    x: {
                        grid: {
                            color: 'rgba(226, 232, 240, 0.1)'
                        },
                        ticks: {
                            color: '#94a3b8'
                        }
                    },
                    y: {
                        grid: {
                            color: 'rgba(226, 232, 240, 0.1)'
                        },
                        ticks: {
                            color: '#94a3b8',
                            callback: function(value) {
                                if (value >= 1000) {
                                    return '$' + value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
                                } else {
                                    return '$' + value;
                                }
                            }
                        }
                    }
                }
            }
        });
        
        // Pie Chart - Wallet Distribution
        const walletCtx = document.getElementById('walletChart').getContext('2d');
        const walletChart = new Chart(walletCtx, {
            type: 'doughnut',
            data: {
                labels: ['Bitcoin', 'Ethereum', 'USDT', 'Solana', 'Others'],
                datasets: [{
                    data: [42, 28, 16, 8, 6],
                    backgroundColor: [
                        '#3b82f6',
                        '#10b981',
                        '#f59e0b',
                        '#8b5cf6',
                        '#64748b'
                    ],
                    borderColor: '#1e293b',
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'right',
                        labels: {
                            color: '#e2e8f0',
                            padding: 20,
                            font: {
                                size: 12
                            }
                        }
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                return `${context.label}: ${context.raw}%`;
                            }
                        }
                    }
                },
                cutout: '60%'
            }
        });
    });
    </script>
</body>
</html>