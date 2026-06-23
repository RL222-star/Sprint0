<%@page import="java.io.*" %>
<%@page import="jakarta.servlet.*" %> 
<%@page import="jakarta.servlet.http.*" %> 

<% 
    String lien = (String) request.getAttribute("lien");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil</title>
</head>
<body>

    <div class="page-wrapper" style="max-width:540px;">
        <div class="card" style="margin-top:60px;text-align:center;">
            <h1><%= lien %></h1>
            <p style="color:#777;margin-bottom:28px;">ETU003904</p>

        </div>
    </div>
