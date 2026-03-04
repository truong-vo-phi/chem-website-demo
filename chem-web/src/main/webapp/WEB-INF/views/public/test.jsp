<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Test Page</title>
    </head>

    <body>
        <h1>JSP is working!</h1>
        <p>Context Path: ${pageContext.request.contextPath}</p>
        <p>Server Time: <%= new java.util.Date() %>
        </p>
    </body>

    </html>