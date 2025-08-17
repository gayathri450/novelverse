<%@ page import="java.util.*,java.sql.*,java.lang.*,javax.servlet.* " %>
<html>
<head>
<title>SignUp Form</title>
</head>
<body>
<%
String un = request.getParameter("unm");
String pw = request.getParameter("pwd");
String em = request.getParameter("eml");
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/novels", "root", "123456");
    String query = "insert into signup values(?,?,?)";
    PreparedStatement pst=con.prepareStatement(query);
pst.setString(1,un); 
pst.setString(2,pw);
pst.setString(3,em);
pst.executeUpdate();
session.setAttribute("user", un);
response.sendRedirect("home.html");
con.close();
} catch (Exception ex) {
    out.println("<h1>" + ex + "</h1>");
}
%>
</body>
</html>