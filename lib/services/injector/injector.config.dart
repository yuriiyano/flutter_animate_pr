// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:stx_animations/blocs/auth/auth_bloc.dart' as _i430;
import 'package:stx_animations/repositories/auth_repository.dart' as _i914;
import 'package:stx_animations/repositories/chats_repository.dart' as _i794;
import 'package:stx_animations/repositories/index.dart' as _i242;
import 'package:stx_animations/repositories/posts_repository.dart' as _i4;
import 'package:stx_animations/repositories/user_repository.dart' as _i419;
import 'package:stx_animations/screens/home/messages/chats/bloc/chats_bloc.dart'
    as _i268;
import 'package:stx_animations/screens/home/messages/posts/posts_bloc.dart'
    as _i671;
import 'package:stx_animations/screens/login/login_form_bloc.dart' as _i295;
import 'package:stx_animations/services/http/http_client.dart' as _i1036;
import 'package:stx_animations/services/http/index.dart' as _i590;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of auth-scope dependencies inside of GetIt
  _i174.GetIt initAuthScope({_i174.ScopeDisposeFunc? dispose}) {
    return _i526.GetItHelper(this).initScope(
      'auth',
      dispose: dispose,
      init: (_i526.GetItHelper gh) {
        gh.singleton<_i1036.HttpClient>(() => _i1036.HttpClient());
        gh.factory<_i914.AuthRepository>(
          () => _i914.AuthRepository(gh<_i590.HttpClient>()),
        );
        gh.factory<_i419.UserRepository>(
          () => _i419.UserRepository(gh<_i590.HttpClient>()),
        );
        gh.singleton<_i430.AuthBloc>(
          () => _i430.AuthBloc(
            authRepository: gh<_i242.AuthRepository>(),
            userRepository: gh<_i242.UserRepository>(),
          ),
        );
        gh.factory<_i295.LoginFormBloc>(
          () => _i295.LoginFormBloc(authRepository: gh<_i914.AuthRepository>()),
        );
      },
    );
  }

  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i794.ChatsRepository>(
      () => _i794.ChatsRepository(gh<_i590.HttpClient>()),
    );
    gh.factory<_i4.PostsRepository>(
      () => _i4.PostsRepository(gh<_i590.HttpClient>()),
    );
    gh.lazySingleton<_i671.PostsBloc>(
      () => _i671.PostsBloc(postsRepository: gh<_i242.PostsRepository>()),
    );
    gh.lazySingleton<_i268.ChatsBloc>(
      () => _i268.ChatsBloc(chatsRepository: gh<_i242.ChatsRepository>()),
    );
    return this;
  }
}
