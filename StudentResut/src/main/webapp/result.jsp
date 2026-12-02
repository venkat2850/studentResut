<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%
request.setCharacterEncoding("UTF-8");

String name = request.getParameter("student_name");
String roll = request.getParameter("roll_number");

String j = request.getParameter("java_marks");
String m = request.getParameter("mysql_marks");
String w = request.getParameter("web_marks");

if (name == null || roll == null || j == null || m == null || w == null ||
    name.trim().isEmpty() || roll.trim().isEmpty()) {
    out.println("Error: Please enter all student details.");
    return;
}

try {
    int java = Integer.parseInt(j.trim());
    int mysql = Integer.parseInt(m.trim());
    int web = Integer.parseInt(w.trim());

    if (java < 0 || java > 100 ||
        mysql < 0 || mysql > 100 ||
        web < 0 || web > 100) {
        out.println("Error: Marks must be between 0 and 100.");
        return;
    }

    int total = java + mysql + web;
    double percentage = total / 3.0;

    // MySQL connection
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/student_db",
        "root",
        "root"
    );

    String sql = "INSERT INTO student_results " +
        "(student_name, roll_number, java_marks, mysql_marks, " +
        "web_marks, total_marks, percentage) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?)";

    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1, name);
    ps.setString(2, roll);
    ps.setInt(3, java);
    ps.setInt(4, mysql);
    ps.setInt(5, web);
    ps.setInt(6, total);
    ps.setDouble(7, percentage);

    int rows = ps.executeUpdate();

    ps.close();
    con.close();

    // Display result
    out.println("<h2>Student Result</h2>");
    out.println("Student Name: " + name + "<br>");
    out.println("Roll Number: " + roll + "<br>");
    out.println("Java Marks: " + java + "<br>");
    out.println("MySQL Marks: " + mysql + "<br>");
    out.println("Web Marks: " + web + "<br>");
    out.println("Total Marks: " + total + "<br>");
    out.println("Percentage: " + String.format("%.1f", percentage) + "%<br>");

    if (rows > 0) {
        out.println("<h3>Result saved successfully in MySQL!</h3>");
    }

} catch (NumberFormatException e) {
    out.println("Error: Enter valid numeric marks.");
} catch (ClassNotFoundException e) {
    out.println("MySQL Driver not found. Check MySQL Connector/J.");
} catch (SQLException e) {
    out.println("Database Error: " + e.getMessage());
}
%>