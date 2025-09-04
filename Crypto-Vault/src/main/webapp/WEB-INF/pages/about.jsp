<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>About Us | CryptoVault</title>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/aboutUs.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.0/css/all.min.css">
</head>
<body>

  <!-- Back Button -->
  <a href="${pageContext.request.contextPath}/home" class="back-button">
    <i class="fas fa-arrow-left"></i> Back to Home
  </a>

  <div class="about-container">
    <!-- Main Content Section -->
    <div class="content-section">
      <h1>About <span>CryptoVault</span></h1>
      <p class="intro-text">
        <strong>CryptoVault</strong> is a secure, user-friendly cryptocurrency wallet management platform built for the next generation of digital finance. Designed with a strong emphasis on transparency, trust, and cutting-edge technology, we aim to redefine how users interact with and safeguard their crypto assets.
      </p>

      <!-- Mission -->
      <div class="mission-section">
        <h2><i class="fas fa-bullseye"></i> Our Mission</h2>
        <p>
          Our mission is to empower individuals and enterprises with complete autonomy over their digital assets. We provide a seamless environment that prioritizes security, scalability, and simplicity—making cryptocurrency accessible to all, regardless of technical background.
        </p>
      </div>

      <!-- Vision -->
      <div class="vision-section">
        <h2><i class="fas fa-eye"></i> Our Vision</h2>
        <p>
          We envision a future where blockchain technology is integrated effortlessly into everyday life. CryptoVault aspires to be the go-to solution for secure asset management in an increasingly decentralized world.
        </p>
      </div>

      <!-- Core Values -->
      <div class="values-section">
        <h2><i class="fas fa-star"></i> Core Values</h2>
        <ul>
          <li><strong>Security First:</strong> End-to-end encryption, cold wallet integration, and multi-factor authentication.</li>
          <li><strong>User-Centric Design:</strong> Built for both first-time users and experienced traders with a clean, modern interface.</li>
          <li><strong>Transparency:</strong> We maintain openness in our policies, processes, and fee structure.</li>
          <li><strong>Innovation:</strong> Constantly evolving to meet the demands of a dynamic blockchain ecosystem.</li>
          <li><strong>Privacy:</strong> We respect user anonymity and ensure their data remains private and protected.</li>
        </ul>
      </div>

      <!-- Founder Section -->
      <div class="team-section">
        <h2><i class="fas fa-users"></i> Meet the Founder</h2>
        <div class="team-member">
          <h3>Shrawan Rijal</h3>
          <p class="role">Founder & Lead Developer</p>
          <p>
            Shrawan Rijal is a passionate blockchain developer and the visionary behind CryptoVault. With a background in software engineering and a sharp focus on cybersecurity, he has created a platform that simplifies crypto management without compromising security. His deep understanding of decentralized systems and user interface design continues to shape the future of CryptoVault.
          </p>
        </div>

        <!-- Profile Section -->
        <div class="profile-section">
          <img src="${pageContext.request.contextPath}/resources/images/admin/author.png" alt="Shrawan Rijal" class="profile-photo">
          <div class="social-links">
            <h3>Connect With Me</h3>
            <a href="#"><i class="fab fa-linkedin"></i> LinkedIn</a>
            <a href="#"><i class="fab fa-github"></i> GitHub</a>
            <a href="#"><i class="fab fa-twitter"></i> Twitter</a>
          </div>
        </div>
      </div>

      <!-- Closing Statement -->
      <div class="closing-section">
        <h2><i class="fas fa-lock"></i> Why Choose CryptoVault?</h2>
        <p>
          Whether you're managing a diversified crypto portfolio or just starting your digital finance journey, CryptoVault is built to be your trusted companion. With us, you're not just storing digital assets—you're securing your future.
        </p>
      </div>

    </div>
  </div>

</body>
</html>
