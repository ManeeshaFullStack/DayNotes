<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Successful</title>

    <!-- Bootstrap CDN -->
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />

    <style>
        .success-card {
            max-width: 450px;
            margin: 90px auto;
            padding: 30px 25px;
            border-radius: 15px;
            background: #ffffff;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
        }
    </style>
</head>

<body class="bg-light">

    <div class="success-card text-center">

        <!-- SUCCESS IMAGE -->
        <img src="/images/register.jpg"
             alt="Success"
             class="img-fluid mb-4"
             style="max-width: 130px;" />

        <h2 class="text-success fw-bold">Registration Successful!</h2>

        <p class="text-muted mt-3 mb-4">
            Your account has been created successfully.
        </p>

        <a href="/login" class="btn btn-primary w-100 py-2">
            Go to Login Page
        </a>

    </div>

</body>
</html>
