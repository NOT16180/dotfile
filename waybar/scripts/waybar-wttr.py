#!/usr/bin/env python

import json
from datetime import datetime

import requests

WEATHER_CODES = {
    "113": "S ",
    "116": "P ",
    "119": "C ",
    "122": "C ",
    "143": "C ",
    "176": "R ",
    "179": "R ",
    "182": "R ",
    "185": "R ",
    "200": "T ",
    "227": "N ",
    "230": "N ",
    "248": "C ",
    "260": "C ",
    "263": "R ",
    "266": "R ",
    "281": "R ",
    "284": "R ",
    "293": "R ",
    "296": "R ",
    "299": "R ",
    "302": "R ",
    "305": "R ",
    "308": "R ",
    "311": "R ",
    "314": "R ",
    "317": "R ",
    "320": "N ",
    "323": "N ",
    "326": "N ",
    "329": "N ",
    "332": "N ",
    "335": "N ",
    "338": "N ",
    "350": "R ",
    "353": "R ",
    "356": "R ",
    "359": "R ",
    "362": "R ",
    "365": "R ",
    "368": "R ",
    "371": "N ",
    "374": "N ",
    "377": "N ",
    "386": "N ",
    "389": "N ",
    "392": "R ",
    "395": "N ",
}

data = {}


weather = requests.get("https://wttr.in/?format=j1").json()


def format_time(time):
    return time.replace("00", "").zfill(2)


def format_temp(temp):
    return (hour["tempC"] + "°").ljust(3)


def format_chances(hour):
    chances = {
        "chanceoffog": "Fog",
        "chanceoffrost": "Frost",
        "chanceofovercast": "Overcast",
        "chanceofrain": "Rain",
        "chanceofsnow": "Snow",
        "chanceofsunshine": "Sunshine",
        "chanceofthunder": "Thunder",
        "chanceofwindy": "Wind",
    }

    conditions = []
    for event in chances.keys():
        if int(hour[event]) > 0:
            conditions.append(chances[event] + " " + hour[event] + "%")
    return ", ".join(conditions)


tempint = int(weather["current_condition"][0]["temp_C"])
extrachar = ""
if tempint > 0 and tempint < 10:
    extrachar = "+"


data["text"] = (
    WEATHER_CODES[weather["current_condition"][0]["weatherCode"]]
    + extrachar
    + weather["current_condition"][0]["temp_C"]
    + "°"
)

data["tooltip"] = (
    f"<b>{weather['current_condition'][0]['weatherDesc'][0]['value']} {weather['current_condition'][0]['temp_C']}°</b>\n"
)
data["tooltip"] += f"Feels like: {weather['current_condition'][0]['FeelsLikeC']}°\n"
data["tooltip"] += f"Wind: {weather['current_condition'][0]['windspeedKmph']}Km/h\n"
data["tooltip"] += f"Humidity: {weather['current_condition'][0]['humidity']}%\n"
for i, day in enumerate(weather["weather"]):
    data["tooltip"] += "\n<b>"
    if i == 0:
        data["tooltip"] += "Today, "
    if i == 1:
        data["tooltip"] += "Tomorrow, "
    data["tooltip"] += f"{day['date']}</b>\n"
    data["tooltip"] += f"⬆️ {day['maxtempC']}° ⬇️ {day['mintempC']}° "
    data[
        "tooltip"
    ] += f"🌅 {day['astronomy'][0]['sunrise']} 🌇 {day['astronomy'][0]['sunset']}\n"
    for hour in day["hourly"]:
        if i == 0:
            if int(format_time(hour["time"])) < datetime.now().hour - 2:
                continue
        data[
            "tooltip"
        ] += f"{format_time(hour['time'])} {WEATHER_CODES[hour['weatherCode']]} {format_temp(hour['tempC'])} {hour['weatherDesc'][0]['value']}, {format_chances(hour)}\n"


print(json.dumps(data))
