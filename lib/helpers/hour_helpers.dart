class HourHelpers {

  static int formatHour(String hours) {
    List<String> parts = hours.split(':');
    int hour = int.parse(parts[0]); 
    int minute = int.parse(parts[1]);
    return hour * 60 + minute;
  }

  static String formatMinutesToHour(int totalMinutes) {
    int hours = totalMinutes ~/ 60; 
    int minutes = totalMinutes % 60; 
    String formattedHours = hours.toString().padLeft(2, '0');
    String formattedMinutes = minutes.toString().padLeft(2, '0');
    return '$formattedHours:$formattedMinutes';
  }
}
