package com.SmartWeather.servlet;

import com.SmartWeather.servlet.WeatherData;
import java.io.*;
import java.net.*;
import org.json.JSONObject;

public class WeatherService {

    private static final String API_KEY = "7028ad3d04506dbf916bcb871fb63963";

    public static WeatherData getWeather(String city) {
        WeatherData wd = new WeatherData();
        try {
            String urlString = "https://api.openweathermap.org/data/2.5/weather?q=" 
                    + city + "&appid=" + API_KEY + "&units=metric";
            URL url = new URL(urlString);

            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");

            BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            String inputLine;
            StringBuffer content = new StringBuffer();
            while ((inputLine = in.readLine()) != null) {
                content.append(inputLine);
            }
            in.close();

            JSONObject obj = new JSONObject(content.toString());
            JSONObject main = obj.getJSONObject("main");
            JSONObject wind = obj.getJSONObject("wind");
            JSONObject weather = obj.getJSONArray("weather").getJSONObject(0);

            wd.setCity(obj.getString("name"));
            wd.setTemperature(main.getDouble("temp"));
            wd.setHumidity(main.getInt("humidity"));
            wd.setWindSpeed(wind.getDouble("speed"));
            wd.setCondition(weather.getString("description"));

        } catch (Exception e) {
            wd.setCity(city);
            wd.setCondition("City not found or API error");
        }

        return wd;
    }
}
