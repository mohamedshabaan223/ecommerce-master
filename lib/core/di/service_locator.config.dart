// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:ecommerce/core/di/register_module.dart' as _i709;
import 'package:ecommerce/features/auth/data/data_sources/local/local_data_sources.dart'
    as _i827;
import 'package:ecommerce/features/auth/data/data_sources/local/local_data_sources_impl.dart'
    as _i881;
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_data_sources.dart'
    as _i96;
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_data_sources_impl.dart'
    as _i282;
import 'package:ecommerce/features/auth/data/repository_impl/auth_repository_impl.dart'
    as _i465;
import 'package:ecommerce/features/auth/domain/repository/auth_repository.dart'
    as _i583;
import 'package:ecommerce/features/auth/domain/use%20cases/sign_in_use_case.dart'
    as _i1030;
import 'package:ecommerce/features/auth/domain/use%20cases/sign_up_use_case.dart'
    as _i191;
import 'package:ecommerce/features/auth/presentation/cubit/cubit/auth_cubit.dart'
    as _i185;
import 'package:ecommerce/features/home/data/data_source/remote/categories_remote_api_data_source.dart'
    as _i1035;
import 'package:ecommerce/features/home/data/data_source/remote/categories_remote_data_source.dart'
    as _i305;
import 'package:ecommerce/features/home/data/repositories/category_repository_impl.dart'
    as _i826;
import 'package:ecommerce/features/home/domian/repositories/category_repository.dart'
    as _i22;
import 'package:ecommerce/features/home/domian/use_cases/category_use_case.dart'
    as _i717;
import 'package:ecommerce/features/home/presentation/cubit/cubit/category_cubit.dart'
    as _i866;
import 'package:ecommerce/features/products/data/data_source/remote/product_remote_api_data_source.dart'
    as _i940;
import 'package:ecommerce/features/products/data/repository/product_repository_impl.dart'
    as _i770;
import 'package:ecommerce/features/products/domain/repository/product_repository.dart'
    as _i879;
import 'package:ecommerce/features/products/domain/use_cases/product_use_case.dart'
    as _i327;
import 'package:ecommerce/features/products/presentation/cubit/cubit/product_cubit.dart'
    as _i595;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.singleton<_i96.AuthDataSources>(
        () => _i282.AuthDataSourcesImpl(gh<_i361.Dio>()));
    gh.lazySingleton<_i879.ProductRepository>(() => _i770.ProductRepositoryImpl(
        prodctRemoteDataSource: gh<_i940.ProductRemoteApiDataSource>()));
    gh.lazySingleton<_i940.ProductRemoteApiDataSource>(
        () => _i940.ProductRemoteApiDataSource(dio: gh<_i361.Dio>()));
    gh.lazySingleton<_i327.ProductUseCase>(
        () => _i327.ProductUseCase(gh<_i879.ProductRepository>()));
    gh.lazySingleton<_i305.CategoriesRemoteDataSource>(
        () => _i1035.CategoriesRemoteApiDataSource(gh<_i361.Dio>()));
    gh.factory<_i595.ProductCubit>(
        () => _i595.ProductCubit(gh<_i327.ProductUseCase>()));
    gh.singleton<_i827.LocalDataSourses>(
        () => _i881.LocalDataSourcesImpl(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i22.CategoryRepository>(() =>
        _i826.CategoryRepositoryImpl(gh<_i305.CategoriesRemoteDataSource>()));
    gh.lazySingleton<_i717.CategoryUseCase>(
        () => _i717.CategoryUseCase(gh<_i22.CategoryRepository>()));
    gh.singleton<_i583.AuthRepository>(() => _i465.AuthRepositoryImpl(
          gh<_i96.AuthDataSources>(),
          gh<_i827.LocalDataSourses>(),
        ));
    gh.lazySingleton<_i866.CategoryCubit>(
        () => _i866.CategoryCubit(gh<_i717.CategoryUseCase>()));
    gh.singleton<_i1030.SignInUseCase>(
        () => _i1030.SignInUseCase(gh<_i583.AuthRepository>()));
    gh.singleton<_i191.SignUpUseCase>(
        () => _i191.SignUpUseCase(gh<_i583.AuthRepository>()));
    gh.singleton<_i185.AuthCubit>(() => _i185.AuthCubit(
          gh<_i1030.SignInUseCase>(),
          gh<_i191.SignUpUseCase>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i709.RegisterModule {}
