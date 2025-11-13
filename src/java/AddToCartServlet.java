/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import mydatabase.Dbconnect;

/**
 *
 * @author user
 */
public class AddToCartServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String sid=request.getParameter("id");
        int id=Integer.parseInt(sid);
        try (PrintWriter out = response.getWriter()) {
            ResultSet rs=Dbconnect.searchRecord(id);
            /* TODO output your page here. You may use following sample code. */
           try
           {
               rs.next();
               int pid=rs.getInt("id");
               String pname=rs.getString("NAME");
               String pcat=rs.getString("category");
               String pimg=rs.getString("image");
               int price=rs.getInt("price");
               String query="insert into cartlist values(?,?,?,?,?)";
               Connection con=Dbconnect.getConnection();
               PreparedStatement pst=con.prepareStatement(query);
               pst.setInt(1,pid);
               pst.setString(2,pname);
               pst.setInt(3,price);
               pst.setString(4,pcat );
               pst.setString(5,pimg);
               pst.executeUpdate();
               response.sendRedirect("home.jsp");
               
           }
           catch(SQLException sql){
               out.print(sql);
           }
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
