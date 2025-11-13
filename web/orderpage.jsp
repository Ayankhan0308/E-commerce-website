<%-- 
    Document   : orderpage
    Created on : 2 Jul, 2024, 6:41:32 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<%@page import ="mydatabase.Dbconnect" %>

<%
    int i=1;
ResultSet rs=Dbconnect.getorderdata();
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
         <br>
         <div class="container">
   <table class="table table-light">
  <thead>
    <tr>
      <th scope="col">Sr.</th>
      <th scope="col">Name</th>
       <th scope="col">Category</th>
      <th scope="col">Price</th>
       <th scope="col">Action</th>
        <th scope="col">Action</th>
     
    </tr>
  </thead>
  <%
            while(rs.next()){
                
            
  %>
  
  <tbody class="table-group-divider">
    <tr>
      <th scope="row"><%= i%></th>
     
      <td><%= rs.getString("name")%></td>
      <td><%= rs.getString("category")%></td>
      <td><%= rs.getInt("price")%></td> 
      <td><a href="#" class="btn btn-primary">Buy</a></td>
      <td><a href="DeleteFromOrder?id=<%=rs.getInt("id")%>" class="btn btn-primary">Cancel</a></td>
    </tr>
   <%
            i++;
            }
   
   %>
 
  </tbody>
   
</table>
    <a href="home.jsp">Back</a>
    </body>
</html>
