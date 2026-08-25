<!DOCTYPE html>
<html lang="en">
<%@page import="java.sql.*" %>
<%@page import="javax.sql.*" %>
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>HTML Registration Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .main {
            background-color: #fff;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
            padding: 20px;
            width: 300px;
        }

        .main h2 {
            color: #4caf50;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
            width: 100%;
            margin-bottom: 15px;
            padding: 10px;
            box-sizing: border-box;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        button[type="submit"] {
            padding: 15px;
            border-radius: 10px;
            border: none;
            background-color: #4caf50;
            color: white;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
        }
    </style>
</head>

<body>
    <div class="main">
        <h2>Registration Form</h2>
        <form action="Registration.jsp">
            <label for="first">First Name:</label>
            <input type="text" id="first" name="first" required />

            <label for="last">Last Name:</label>
            <input type="text" id="last" name="last" required />

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required />

            <label for="password">Password:</label>
            <input type="password" id="password" name="password"
                   pattern="^(?=.*\d)(?=.*[a-zA-Z])(?=.*[^a-zA-Z0-9])\S{8,}$" 
                   title="Password must contain at least one number, 
                           one alphabet, one symbol, and be at 
                           least 8 characters long" required />

            <label for="repassword">Re-type Password:</label>
            <input type="password" id="repassword" name="repassword" required />

            <label for="mobile">Contact:</label>
            <input type="text" id="mobile" name="mobile" maxlength="10" required />

            <label for="gender">Gender:</label>
            <select id="gender" name="gender" required>
                <option value="male">
                    Male
                </option>
                <option value="female">
                    Female
                </option>
                <option value="other">
                    Other
                </option>
            </select>

            <button type="submit">
                Submit
            </button>
        </form>
    </div>
    
    <%
        try{
        	if((request.getParameter("password").trim().equals(request.getParameter("repassword").trim())&&(request.getParameter("password").trim().length()>5)))
        	{
        	 Class.forName("com.mysql.cj.jdbc.Driver");
        	 Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/db","root","");
             PreparedStatement pstmt=con.prepareStatement("INSERT INTO makaan(firstname,lastname,email,pass,contact,gender) VALUES (?,?,?,?,?,?);");
              pstmt.setString(1,request.getParameter("first"));
              pstmt.setString(2,request.getParameter("last"));
              pstmt.setString(3,request.getParameter("email"));
              pstmt.setString(4,request.getParameter("password"));
              pstmt.setLong(5,Long.parseLong(request.getParameter("mobile")));
              pstmt.setString(6,request.getParameter("gender"));
              pstmt.executeUpdate();
              %>
              <div style="background-color: green;
                           color:White;
                            display:flex;
                            text-align: center;">
                        <div>User Registered Successfully</div>
                        <div><a href="Login.jsp">Login</a></div>
              </div>
              
              <% 
        	}
        	else{
        	%>
        	
        	 <div style="background-color: green;
                    color:White;
                     display:flex;
                     text-align: center;">
                 <div>Invalid details please try again</div>
       </div>
        	<%
        	
        	
        	}
        }
        catch(Exception e){
        	%>
            <div style="background-color: green;
                    color:White;
                     display:flex;
                     text-align: center;">
                 <div>Please Register New User</div>
       </div>
       <% 
        }
    
    %>
    
</body>
</html>