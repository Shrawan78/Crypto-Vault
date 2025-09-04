<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Contact Us</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/contact.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
 <!-- Back Button -->
  <a href="${pageContext.request.contextPath}/home" class="back-button">
    <i class="fas fa-arrow-left"></i> Back to Home
  </a>

  <div class="contact-container">
    <h1>Contact Us</h1>
    <p>If you have any questions, suggestions, or issues, feel free to reach out. We'd love to hear from you!</p>

    <form action="#" method="post" class="contact-form">
      <input type="text" name="name" placeholder="Your Name" required>
      <input type="email" name="email" placeholder="Your Email" required>
      <textarea name="message" rows="6" placeholder="Your Message" required></textarea>
      <button type="submit">Send Message</button>
    </form>

    <div class="contact-info">
      <p><strong>Email:</strong> shrawanrijal.dev@gmail.com</p>
      <p><strong>Phone:</strong> +977-98XXXXXXXX</p>
      <p><strong>Location:</strong> Kathmandu, Nepal</p>
    </div>
  </div>
</body>
</html>
