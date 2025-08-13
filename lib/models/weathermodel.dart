class Weathermodel {
  final String cityName;
  final String image;
  final DateTime date;
  final double currentTemp;
  final double maxTemp;
  final double minTemp;
  final String condition;
  Weathermodel(
      {required this.cityName,
      required this.image,
      required this.date,
      required this.condition,
      required this.currentTemp,
      required this.maxTemp,
      required this.minTemp});
  factory Weathermodel.fromjson(json) {
    return Weathermodel(
        cityName: json['location']['name'],
        date: DateTime.parse(json['current']['last_updated']),
        image: json['current']['condition']['icon'],
        condition: json['current']['condition']['text'],
        currentTemp: json['current']['temp_c'],
        maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
        minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c']);
  }
}
