<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SmartWeather - Weather Forecast App</title>
    <style>
        body {
            font-family: "Poppins", sans-serif;
            background: linear-gradient(135deg, #a29bfe, #74b9ff);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }

        .container {
            background: #ffffff;
            width: 400px;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .container:hover {
            transform: scale(1.02);
        }

        h1 {
            color: #0984e3;
            font-size: 30px;
            margin-bottom: 10px;
        }

        p {
            color: #636e72;
            font-size: 15px;
            margin-bottom: 30px;
        }

        input[type="text"] {
            width: 85%;
            padding: 12px;
            border: 1px solid #dfe6e9;
            border-radius: 8px;
            font-size: 16px;
            outline: none;
            transition: 0.3s;
        }

        input[type="text"]:focus {
            border-color: #0984e3;
            box-shadow: 0 0 5px rgba(9, 132, 227, 0.5);
        }

        button {
            background-color: #0984e3;
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 12px 20px;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s ease;
            margin-top: 20px;
        }

        button:hover {
            background-color: #74b9ff;
        }

        .weather-icon {
            font-size: 50px;
            margin-bottom: 10px;
        }

        footer {
            margin-top: 20px;
            font-size: 12px;
            color: #636e72;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="weather-icon">☀️</div>
        <h1>SmartWeather</h1>
        <p>Get real-time weather updates instantly!</p>

        <form action="WeatherServlet" method="get">
            <input type="text" name="city" placeholder="Enter City Name" required>
            <br>
            <button type="submit">Check Weather 🌦️</button>
        </form>

        <footer>Powered by OpenWeatherMap API</footer>
    </div>
</body>
</html>
