<%@ page import="java.util.*,java.sql.*,java.lang.*,javax.servlet.*,javax.servlet.http.*" %>
<html>
<head>
<title>Login Form</title>
</head>
<body>
<%
String un = request.getParameter("unm");
String pw = request.getParameter("pwd");
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/novels", "root", "123456");
    String query = "select email_id from signup where username=? and password=?";
    PreparedStatement pst = con.prepareStatement(query);
    pst.setString(1, un);
    pst.setString(2, pw);
    ResultSet rs = pst.executeQuery();
    if (rs.next()) {
         
        session.setAttribute("user", un);
        session.setAttribute("email",rs.getString(1));
       response.sendRedirect("home.jsp");
    } else {
        response.sendRedirect("signup.html");
    }
    con.close();
} catch (Exception ex) {
    out.println("<h1>" + ex + "</h1>");
}
%>
</body>
</html>

