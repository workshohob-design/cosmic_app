import 'package:cosmic_app/core/assets/app_icons.dart';
import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:cosmic_app/futures/favorite/presintation/pages/favorite_page.dart';
import 'package:cosmic_app/futures/home/data/data_sources/home_remote_data_sources.dart';
import 'package:cosmic_app/futures/home/data/repo/home_repo_impl.dart';
import 'package:cosmic_app/futures/home/presintation/cubit/home_cubit.dart';
import 'package:cosmic_app/futures/home/presintation/pages/home_page.dart';
import 'package:cosmic_app/futures/home/presintation/pages/more_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int index = 0;
  List<Widget> pages = [
    BlocProvider(
      create: (context) => HomeCubit(HomeRepoImpl(HomeRemoteDataSourcesImpl())),
      child: HomePage(),
    ),
    BlocProvider(
      create: (context) => HomeCubit(HomeRepoImpl(HomeRemoteDataSourcesImpl())),
      child: FavoritePage(),
    ),
    BlocProvider(
      create: (context) => HomeCubit(HomeRepoImpl(HomeRemoteDataSourcesImpl())),
      child: MorePage(),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: pages[index],
      bottomNavigationBar: Container(
        height: 72,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.elevation,
              blurRadius: 16,
              blurStyle: BlurStyle.outer,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
          child: BottomNavigationBar(
            elevation: 0,
            onTap: (value) {
              index = value;
              setState(() {});
            },
            currentIndex: index,
            backgroundColor: Colors.black38,
            selectedItemColor: AppColors.accent,
            unselectedItemColor: AppColors.stroke,
            type: BottomNavigationBarType.fixed,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            items: [
              BottomNavigationBarItem(
                icon: Image.asset(
                  AppIcons.home_off,
                  colorBlendMode: BlendMode.srcIn,
                  color: index == 0 ? AppColors.accent : AppColors.stroke,
                ),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Image.asset(
                  AppIcons.fav_off,
                  colorBlendMode: BlendMode.srcIn,
                  color: index == 1 ? AppColors.accent : AppColors.stroke,
                ),
                label: "Favorites",
              ),
              BottomNavigationBarItem(
                icon: Image.asset(
                  AppIcons.more_on,
                  colorBlendMode: BlendMode.srcIn,
                  color: index == 2 ? AppColors.accent : AppColors.stroke,
                ),
                label: "More",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
