abstract class LocalDataSourses {
  Future<void> saveToken(String token);
  Future<String?> getToken();
}
