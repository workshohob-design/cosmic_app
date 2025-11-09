import 'package:cosmic_app/core/pages/bottom_nav_bar.dart';
import 'package:cosmic_app/core/routes/app_pages.dart';
import 'package:cosmic_app/futures/auth/data/data_sources/auth_remote_data_sources.dart';
import 'package:cosmic_app/futures/auth/data/repo/auth_repo_impl.dart';
import 'package:cosmic_app/futures/auth/presintation/cubit/auth_cubit.dart';
import 'package:cosmic_app/futures/auth/presintation/pages/sign_in.dart';
import 'package:cosmic_app/futures/auth/presintation/pages/sign_up.dart';
import 'package:cosmic_app/futures/auth/presintation/pages/splash_page.dart';
import 'package:cosmic_app/futures/home/data/model/palnet_model.dart';
import 'package:cosmic_app/futures/home/presintation/pages/details_page.dart';
import 'package:cosmic_app/futures/favorite/presintation/pages/favorite_page.dart';
import 'package:cosmic_app/futures/home/presintation/pages/home_page.dart';
import 'package:cosmic_app/futures/home/presintation/pages/more_page.dart';
import 'package:cosmic_app/futures/profile/data/data_sources/profile_remote_data_sources.dart';
import 'package:cosmic_app/futures/profile/data/repo/profile_repo_impl.dart';
import 'package:cosmic_app/futures/profile/presintation/cubit/profile_cubit.dart';
import 'package:cosmic_app/futures/profile/presintation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static Route<dynamic> generateRouts(RouteSettings settings) {
    final dynamic arg = settings.arguments;
    switch (settings.name) {
      case AppPages.splash:
        return MaterialPageRoute(builder: (context) => SplashPage());
      case AppPages.home:
        return MaterialPageRoute(builder: (context) => HomePage());
      case AppPages.signIn:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) =>
                FAuthCubit(AuthRepoImpl(AuthRemoteDataSourcesImpl())),
            child: SignIn(),
          ),
        );
      case AppPages.signUp:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) =>
                FAuthCubit(AuthRepoImpl(AuthRemoteDataSourcesImpl())),
            child: SignUp(),
          ),
        );
      case AppPages.bottomNavBar:
        return MaterialPageRoute(builder: (context) => BottomNavBar());
      case AppPages.more:
        return MaterialPageRoute(builder: (context) => MorePage());
      case AppPages.favorite:
        return MaterialPageRoute(builder: (context) => FavoritePage());
      case AppPages.details:
        final PalnetModel planet = arg;
        return MaterialPageRoute(
          builder: (context) => DetailsPage(planet: planet),
        );
      case AppPages.profile:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) =>
                ProfileCubit(ProfileRepoImpl(ProfileRemoteDataSourcesImpl())),
            child: ProfilePage(),
          ),
        );
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        body: Center(
          child: Text('404 page not found', style: TextStyle(fontSize: 24.0)),
        ),
      ),
    );
  }
}
