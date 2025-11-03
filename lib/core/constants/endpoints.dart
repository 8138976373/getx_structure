final class EndPoints {
  static const String baseUrl ='';
      // 'https://safvanputhalath.in/clubz/api.php'; //TODO
  // 'https://safvanputhalath.in/clubz/testaa/api.php';
  static String get userList => '${baseUrl}api/users?page=1';
  static String get userDetail => '${baseUrl}api/users/{id}';
  static const imageUrlDummy = '';
  static String get membersList => '${baseUrl}api/users?page=1';
  static String get addMember => baseUrl;
  static String get addFootballer => baseUrl;
  static const String imgBaseUrl =
      'https://raw.githubusercontent.com/8138976373/dp/';
}