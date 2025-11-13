package mydatabase;


import java.sql.*;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author user
 */
public class Dbconnect {
     public static Connection con=null;
     public  static Connection getConnection()
       {
            
        try
        {
            con=DriverManager.getConnection("jdbc:derby://localhost:1527/onlineshop","ayan","7786");
           System.out.println("Connection Done");
        }
        catch(SQLException sql)
                {
                  System.out.println("Connection Not Done");
                }
        return con;
       }
     
   /*  public static void insertRecord(int rollno,String name,String branch ){
     
     String query="insert into studinfo values(?,?,?)";
     try{
         PreparedStatement pst=con.prepareStatement(query);
         pst.setInt(1,rollno);
         pst.setString(2, name);
         pst.setString(3,branch);
         pst.executeUpdate();
     }
     catch(SQLException sql){
        
     }
             
     
     }*/
     public double getcarttotal()
     {
         double total=0;
         try
         {
             Statement st=con.createStatement();
             ResultSet rs=st.executeQuery("select * from cartlist");
             
             while(rs.next())
             {
                 total = total+rs.getDouble("price");
             }
         }
         catch(SQLException sql){
             
         }
         return total;
     }
     
      public static void deleteRecordfromorder(int id)
     {
     String query="delete from orderlist where id=?";
     try
     {
     PreparedStatement pst=con.prepareStatement(query);
     pst.setInt(1, id);
     pst.executeUpdate();
     }
     catch(SQLException sql)
     {
     
     }
     
     }
     public static void deleteRecord(int id)
     {
     String query="delete from cartlist where id=?";
     try
     {
     PreparedStatement pst=con.prepareStatement(query);
     pst.setInt(1, id);
     pst.executeUpdate();
     }
     catch(SQLException sql)
     {
     
     }
     
     }

    
     
     
       public static ResultSet getData(){
           ResultSet rs=null;
           try{
               Statement st=con.createStatement();
               rs=st.executeQuery("select * from product");
          
           }
           catch(SQLException sql){
               
           }
           return rs;
       }
        public static ResultSet searchRecord(int id)
     {
         String query = "select * from product where id=?";
         ResultSet rs=null;
         try
         {
             PreparedStatement pst=con.prepareStatement(query);
         pst.setInt(1,id);
         rs=pst.executeQuery();
         }
         catch(SQLException sql)
         {
             
         }
         return rs;
         }
         public static ResultSet getcart(){
           ResultSet rs=null;
           try{
               Statement st=con.createStatement();
               rs=st.executeQuery("select * from cartlist");
          
           }
           catch(SQLException sql){
               
           }
           return rs;
       }
       
       public static void reset(){
           
     
     String query="delete  from cartlist ";
     try
     {
     PreparedStatement pst=con.prepareStatement(query);
   
     pst.executeUpdate();
     }
     catch(SQLException sql)
     {
     
     }
       }
     
           
       
         public static ResultSet getorder( int id){
              String query="select * from cartlist where id=?";
           ResultSet rs=null;
           try{
              
               PreparedStatement pst= con.prepareStatement(query);
               pst.setInt(1,id);
               rs=pst.executeQuery();
           }
           catch(SQLException sql){
               
           }
           return rs;
       }
         public static ResultSet getorderdata(){
           ResultSet rs=null;
           try{
               Statement st=con.createStatement();
               rs=st.executeQuery("select * from orderlist");
          
           }
           catch(SQLException sql){
               
           }
           return rs;
       }
}
       /*
     public static void deleteRecord(int roll)
     {
     String query="delete from studinfo where rollno=?";
     try
     {
     PreparedStatement pst=con.prepareStatement(query);
     pst.setInt(1, roll);
     pst.executeUpdate();
     }
     catch(SQLException sql)
     {
     
     }
     
     }
     public static ResultSet searchRecord(int roll)
     {
         String query = "select * from studinfo where id=?";
         ResultSet rs=null;
         try
         {
             PreparedStatement pst=con.prepareStatement(query);
         pst.setInt(1,roll);
         rs=pst.executeQuery();
         }
         catch(SQLException sql)
         {
             
         }
         return rs;
         }
     public static void updateRecord(int rollno,String name,String branch)
     {
         String query ="update studinfo set name=?,branch=? where rollno=?";
         try
         {
             PreparedStatement pst=con.prepareStatement(query);
             pst.setString(1,name);
             pst.setString(2,branch);
             pst.setInt(3,rollno);
             pst.executeUpdate();
         }
         catch(SQLException sql)
         {
             
         }
     }*/
