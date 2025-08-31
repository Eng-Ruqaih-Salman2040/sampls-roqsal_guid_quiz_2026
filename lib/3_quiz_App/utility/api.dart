class Api {
  static const String baseUrl = "http://192.168.0.196/quizapp/api/";
  static const String register = "${baseUrl}register.php";
  static const String login = "${baseUrl}login.php";
  static const String category = "${baseUrl}api.php?action=category";
  static const String quiz = "${baseUrl}api.php?action=quiz";
  static const String score = "${baseUrl}score.php";
  static const String viewPhoto = "${baseUrl}viewphoto.php";
  
  static String getPhotoUrl(String type, int id) {
    return "$viewPhoto?type=$type&id=$id";
  }
}