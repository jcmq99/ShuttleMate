class Shuttle {
  String route;
  String time;
  String day;
  String stop;
  String busType;

  Shuttle({
    required this.route,
    required this.time,
    required this.day,
    required this.stop,
    required this.busType,
  });

  // Convert a Shuttle object into JSON.
  Map<String, dynamic> toJson() {
    return {
      'route': route,
      'time': time,
      'day': day,
      'stop': stop,
      'busType': busType,
    };
  }

  // Convert JSON back into a Shuttle object.
  factory Shuttle.fromJson(Map<String, dynamic> json) {
    return Shuttle(
      route: json['route'] as String,
      time: json['time'] as String,
      day: json['day'] as String,
      stop: json['stop'] as String,
      busType: json['busType'] as String,
    );
  }
}
