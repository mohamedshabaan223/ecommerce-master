import 'package:ecommerce/core/error/app_exception.dart';
import 'package:ecommerce/core/resources/api_constants.dart';
import 'package:ecommerce/features/auth/data/data_sources/local/local_data_sources.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Singleton(as: LocalDataSourses)
class LocalDataSourcesImpl implements LocalDataSourses {
  final SharedPreferences sharedPref;

  const LocalDataSourcesImpl(this.sharedPref);

  @override
  Future<String?> getToken() async {
    try {
      return sharedPref.getString(CashedConstant.token);
    } catch (error) {
      throw LocalException(message: 'the token does not exits');
    }
  }

  @override
  Future<void> saveToken(String token) async {
    try {
      await sharedPref.setString(CashedConstant.token, token);
    } catch (error) {
      throw LocalException(message: 'the token does not exits');
    }
  }
}
