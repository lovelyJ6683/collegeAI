<%@ page import="com.lyj.service.AdministratorService" %>
<%@ page import="com.lyj.service.impl.AdministratorServiceImpl" %><%--
  Created by IntelliJ IDEA.
  User: 13791
  Date: 2025/11/22
  Time: 18:32
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
        }

        body {
            /* 将背景渐变替换为背景图片 */
            background-image: url('../image/suep1.jpg'); /*  替换为你的图片路径 */
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        /* 新增系统标题样式 */
        .system-title {
            position: absolute;
            top: 20px;
            width: 100%;
            text-align: center;
        }

        .system-title h1 {
            color: white;
            font-size: 32px;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
            margin: 0;
        }

        .login-container {
            background-color: rgba(255, 255, 255, 0.9); /* 添加半透明背景使内容更易读 */
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 420px;
            padding: 40px 30px;
            transition: transform 0.3s ease;
        }

        .login-container:hover {
            transform: translateY(-5px);
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .login-header h1 {
            color: #333;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .login-header p {
            color: #666;
            font-size: 15px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 500;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 14px 16px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s;
        }

        .form-control:focus {
            border-color: #4d90fe;
            box-shadow: 0 0 0 2px rgba(77, 144, 254, 0.2);
            outline: none;
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 10px;
        }

        .btn-login:hover {
            background: linear-gradient(to right, #5a0db5, #1c68e6);
            box-shadow: 0 5px 15px rgba(37, 117, 252, 0.4);
        }

        .btn-login:active {
            transform: translateY(2px);
        }

        .login-footer {
            text-align: center;
            margin-top: 25px;
            color: #777;
            font-size: 14px;
        }

        .login-footer a {
            color: #2575fc;
            text-decoration: none;
            transition: color 0.2s;
        }

        .login-footer a:hover {
            color: #1c68e6;
            text-decoration: underline;
        }

        .error-message {
            color: #e74c3c;
            font-size: 14px;
            margin-top: 5px;
            display: none;
        }

        @media (max-width: 480px) {
            .login-container {
                padding: 30px 20px;
            }

            .login-header h1 {
                font-size: 24px;
            }

            .system-title h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <!-- 添加系统标题 -->
    <div class="system-title">
        <h1>上海电力大学人工智能学部后台管理系统</h1>
    </div>

    <div class="login-container">
        <div class="login-header">
            <h1>用户登录</h1>
            <p>请输入您的账号和密码</p>
        </div>

        <%
            AdministratorService administratorService = new AdministratorServiceImpl();
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            if (username != null && password != null && !username.isEmpty() && !password.isEmpty()) {
                if (administratorService.login(username, password) != null) {
                    out.print("<script>alert('登录成功'); window.location='main.jsp';</script>");
                } else {
                    out.print("<script>alert('登录失败');</script>");
                }
            }
        %>

        <form id="loginForm" action="login.jsp" method="post">
            <div class="form-group">
                <label for="username">账号</label>
                <input type="text" id="username" name="username" class="form-control" placeholder="请输入用户名" required>
                <div class="error-message" id="usernameError">请输入有效的用户名</div>
            </div>

            <div class="form-group">
                <label for="password">密码</label>
                <input type="password" id="password" name="password" class="form-control" placeholder="请输入密码" required>
                <div class="error-message" id="passwordError">密码不能为空</div>
            </div>

            <button type="submit" class="btn-login">登录</button>
        </form>
    </div>

    <script>
       document.getElementById('loginForm').addEventListener('submit', function(e) {
           let isValid = true;
           const username = document.getElementById('username').value.trim();
           const password = document.getElementById('password').value;

           // 验证用户名
           if (username === '') {
               document.getElementById('usernameError').style.display = 'block';
               isValid = false;
           } else {
               document.getElementById('usernameError').style.display = 'none';
           }

           // 验证密码
           if (password === '') {
               document.getElementById('passwordError').style.display = 'block';
               isValid = false;
           } else {
               document.getElementById('passwordError').style.display = 'none';
           }

           // 如果验证失败，阻止表单提交
           if (!isValid) {
               e.preventDefault();
           }

           // 输入时清除错误提示
           document.getElementById('username').addEventListener('input', function () {
               document.getElementById('usernameError').style.display = 'none';
           });

           document.getElementById('password').addEventListener('input', function () {
               document.getElementById('passwordError').style.display = 'none';
           });
       })
    </script>
</body>
</html>
