<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>
<link rel="stylesheet" type="text/css"
    href="${pageContext.request.contextPath}/css/header.css" />
<link rel="stylesheet" type="text/css"
    href="${pageContext.request.contextPath}/css/home.css" />
<link rel="stylesheet" type="text/css"
    href="${pageContext.request.contextPath}/css/footer.css" />
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <div class="main-body">
        <div class="content-wrapper">
            <section class="hero-section">
                <h1>Welcome to Our Platform</h1>
                <p class="hero-text">We provide innovative solutions tailored to your business needs</p>
                <a href="#" class="cta-button">Explore Features</a>
            </section>
            
            <section class="services-section">
                <h2 class="section-title">Our Services</h2>
                <div class="services-grid">
                    <div class="service-card web-dev">
                        <div class="card-icon">💻</div>
                        <h3>Web Development</h3>
                        <p>Custom websites built with modern technologies for optimal performance.</p>
                    </div>
                    <div class="service-card mobile-sol">
                        <div class="card-icon">📱</div>
                        <h3>Mobile Solutions</h3>
                        <p>Cross-platform mobile applications that engage your audience.</p>
                    </div>
                    <div class="service-card cloud-serv">
                        <div class="card-icon">☁️</div>
                        <h3>Cloud Services</h3>
                        <p>Scalable cloud infrastructure to grow with your business.</p>
                    </div>
                </div>
            </section>
        </div>
    </div>
    
    <jsp:include page="footer.jsp" />
</body>
</html>