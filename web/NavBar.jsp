<%-- 
    Document   : NavBar.jsp
    Created on : 28 Jun, 2024, 9:48:06 AM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    </head>
    <body>
        
        <nav class="navbar navbar-expand-lg bg-body-tertiary" data-bs-theme="dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#"></a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
<!--      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="home.jsp">Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link"   href="Cart.jsp">Cart</a>
        </li>
          <li class="nav-item">
              <a class="nav-link" href="orderpage.jsp">Orders</a>
        </li>
          
        <li class="nav-item">
              <a class="nav-link" href="loginpage.jsp">Login</a>
        </li>
        <li class="nav-item">
              <a class="nav-link" href="LogoutPage.jsp">Logout</a>
        </li>
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Category
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="#">Computer</a></li>
            <li><a class="dropdown-item" href="#">Another action</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="#">Something else here</a></li>
          </ul>
        </li>
        
      </ul>      ye code pehle kahai ina active button wala-->
<%
    String currentPage = request.getRequestURI();
%>

<ul class="navbar-nav me-auto mb-2 mb-lg-0">
    <li class="nav-item">
        <a class="nav-link <%= currentPage.contains("home.jsp") ? "active" : "" %>" href="home.jsp">Home</a>
    </li>

    <li class="nav-item">
        <a class="nav-link <%= currentPage.contains("Cart.jsp") ? "active" : "" %>" href="Cart.jsp">Cart</a>
    </li>

    <li class="nav-item">
        <a class="nav-link <%= currentPage.contains("orderpage.jsp") ? "active" : "" %>" href="orderpage.jsp">Orders</a>
    </li>

    <li class="nav-item">
        <a class="nav-link <%= currentPage.contains("loginpage.jsp") ? "active" : "" %>" href="loginpage.jsp">Login</a>
    </li>

    <li class="nav-item">
        <a class="nav-link <%= currentPage.contains("LogoutPage.jsp") ? "active" : "" %>" href="LogoutPage.jsp">Logout</a>
    </li>

    <li class="nav-item dropdown">
        <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="#">Computer</a></li>
            <li><a class="dropdown-item" href="#">Another action</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="#">Something else here</a></li>
        </ul>
    </li>
</ul>

      <form class="d-flex" role="search">
        <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search">
        <button class="btn btn-outline-success" type="submit">Search</button>
      </form>
    </div>
  </div>
</nav>
    
        
      
    </body>
</html>
