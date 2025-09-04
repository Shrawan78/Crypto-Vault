<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import ="jakarta.servlet.http.HttpSession" %>
<%@ page import="jakarta.servlet.http.HttpServletRequest" %>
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