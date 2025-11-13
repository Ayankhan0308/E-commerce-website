<%-- 
    Document   : Cart
    Created on : 28 Jun, 2024, 10:37:39 AM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import ="mydatabase.Dbconnect" %>

<%
Connection con= Dbconnect.getConnection();
ResultSet rs=Dbconnect.getcart();
rs.next();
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
                <h2><center>YOUR CARTLIST<center></h2> <h3><a href="Reset">Reset</a></h3>
         <%
                while(rs.next())
                {
         %>       
                
        <%-- <div class="card mt-2" style="width: 18rem;">
             <img src="<%= rs.getString("IMAGE")%>" class="card-img-top" alt="...">
             <div class="card-body">
                 <h5 class="card-title">Product Title :<%=rs.getString("NANE")%></h5>
                     <p class="card-text">Product Price.Rs.<%=rs.getString("PRICE")%></p>
                     <p class="card-text">Category.<%=rs.getString("CATEGORY")%></p>
                     <a href="Orderservlet?id=<%=rs.getInt("id")%>" class="btn btn-primary">ORDER</a>
                     <a href="delete?id=<%=rs.getInt("id")%>" class="btn btn-primary">Delete</a>
            --%>           
                     
                     <div class="card mb-3" style="max-width: 500px;">
  <div class="row g-0">
    <div class="col-md-4">
      <img src="<%= rs.getString("IMAGE")%>" class="img-fluid rounded-start" alt="...">
    </div>
    <div class="col-md-8">
      <div class="card-body">
          <h5 class="card-title">Product Title :<%=rs.getString("NAME")%></h5>
                     <p class="card-text">Product Price.<%=rs.getInt("PRICE")%></p>
                     <p class="card-text">Category.<%=rs.getString("CATEGORY")%></p>
                     <a href="Orderdata?id=<%=rs.getInt("id")%>" class="btn btn-primary">ORDER</a>
                     <a href="delete?id=<%=rs.getInt("id")%>" class="btn btn-primary">Delete</a>
                       
       
        <p class="card-text"><small class="text-body-secondary">Last updated 3 mins ago</small></p>
      </div>
    </div>
  </div>
</div>
             
         
                     
                <%
                
                }
                %>
             </div>
             </div>
             </div>                
       <%-- <center> <h2>   YOUR CARTLIST </h2><center><br><br>  
   <table border="2">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price</th>
            <th>Category</th>
         
        </tr>
        <%
        while(rs.next())
        {
        %>
        <tr>
            <td><%=rs.getInt("id")%></td>
            <td><%=rs.getString("nane")%></td>
            <td><%=rs.getString("price")%></td>
            <td><%=rs.getString("category")%></td>
            <td><a href="Order"</a>Order</td>
            <td><a href="Cencel"</a>Cancel</td>
        </tr>
        <%
        
        }
        %>
       
        
</table> 
         <form action="delete.jsp">
        Enter the Id of product you want to DELETE<input type="text" name="t1">
        <input type="submit" value="DELETE" name="btn"> 
       </form>
        --%>
    </body>
</html>
