<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page import="com.SmartWeather.servlet.WeatherData" %>
<%
    WeatherData wd = (WeatherData) request.getAttribute("weather");
    String condition = wd.getCondition().toLowerCase();
    String icon = "🌤️";
    if (condition.contains("rain")) icon = "🌧️";
    else if (condition.contains("cloud")) icon = "☁️";
    else if (condition.contains("clear")) icon = "☀️";
    else if (condition.contains("storm")) icon = "🌩️";
    else if (condition.contains("snow")) icon = "❄️";
%>
<!DOCTYPE html>
<html>
<head>
    
    <meta charset="UTF-8">
    <title>Weather in <%= wd.getCity() %></title>
    
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="result-card">
        <div class="city-name">Weather in <%= wd.getCity() %></div>
        <div class="icon"><%= icon %></div>
        <div class="temp"><%= wd.getTemperature() %>°C</div>

        <div class="details">
            <p>💧 <strong>Humidity:</strong> <%= wd.getHumidity() %>%</p>
            <p>🌬️ <strong>Wind Speed:</strong> <%= wd.getWindSpeed() %> km/h</p>
            <p>🌈 <strong>Condition:</strong> <%= wd.getCondition() %></p>
        </div>

        <a href="index.jsp" class="back-btn">🔁 Check Another City</a>
        <footer>Powered by OpenWeatherMap API</footer>
    </div>
</body>
</html>
