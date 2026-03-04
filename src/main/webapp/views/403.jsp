<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>403 - Không có quyền truy cập</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        body {
            margin: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #0b4dbb, #1e90ff);
        }

        .error-container {
            background: white;
            padding: 50px 40px;
            border-radius: 14px;
            text-align: center;
            width: 420px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.25);
            animation: fadeIn 0.4s ease-in-out;
        }

        .error-code {
            font-size: 80px;
            font-weight: 700;
            color: #e53935;
            margin: 0;
        }

        .error-title {
            font-size: 22px;
            font-weight: 600;
            margin: 10px 0;
            color: #333;
        }

        .error-message {
            font-size: 15px;
            color: #666;
            margin-bottom: 25px;
        }

        .btn-home {
            display: inline-block;
            padding: 10px 18px;
            background: #0b4dbb;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            transition: 0.2s;
        }

        .btn-home:hover {
            background: #083a8c;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-10px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>

<div class="error-container">
    <p class="error-code">403</p>

    <p class="error-title">Không có quyền truy cập</p>

    <p class="error-message">
        ${errorMessage != null ? errorMessage : "Bạn không có quyền sử dụng chức năng này."}
    </p>

    <a class="btn-home"
       href="${pageContext.request.contextPath}/admin/news">
        Quay về Trang Tin Tức
    </a>
</div>

</body>
</html>