
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import ="mydatabase.Dbconnect" %>

<%
Connection con= Dbconnect.getConnection();
ResultSet rs=Dbconnect.getData();
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        </head>
        
        <body>
        <%@include file="NavBar.jsp"%>
        <div class="container">
            <div class="row">
         <%
                while(rs.next())
                {
         %>       
                
         <div class="card mt-2" style="width: 13rem;">
             <img src="<%= rs.getString("IMAGE")%>" class="card-img-top" alt="...">
                     <div class="card-body">
                 <h5 class="card-title">Product Title :<%=rs.getString("NAME")%></h5>
                     <p class="card-text">Product Price.<%=rs.getInt("PRICE")%></p>
                     <p class="card-text">Category.<%=rs.getString("CATEGORY")%></p>
                     <a href="AddToCartServlet?id=<%=rs.getInt("id")%>"  class="btn btn-primary">Add To Cart</a>
                     
             </div>
        </div> 
                     
                <%
                
                }
                %>
             </div>
             </div>
               
        </body>
</html>
