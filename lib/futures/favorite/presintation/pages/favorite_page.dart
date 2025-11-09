import 'package:cosmic_app/core/assets/app_icons.dart';
import 'package:cosmic_app/core/assets/app_image.dart';
import 'package:cosmic_app/core/routes/app_pages.dart';
import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:cosmic_app/core/themes/app_textStyle.dart';
import 'package:flutter/material.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 72,
        elevation: 16,
        toolbarHeight: 84,
        shadowColor: AppColors.elevation,
        backgroundColor: Colors.black38,
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
          side: BorderSide(color: AppColors.darkBG),
        ),
        leading: Row(
          children: [
            SizedBox(width: 24),
            InkWell(
              borderRadius: BorderRadius.circular(44),
              onTap: () {},
              child: Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(44),
                  border: Border.all(color: AppColors.darkBG),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 16,
                      color: Colors.black26,
                      blurStyle: BlurStyle.outer,
                    ),
                  ],
                ),
                child: Image.asset(AppIcons.icon_settings),
              ),
            ),
          ],
        ),
        actions: [
          InkWell(
            borderRadius: BorderRadius.circular(44),
            onTap: () {
              Navigator.pushNamed(context, AppPages.profile);
            },
            child: Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(44),
                border: Border.all(color: AppColors.darkBG),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 16,
                    color: Colors.black26,
                    blurStyle: BlurStyle.outer,
                  ),
                ],
              ),
              child: Image.asset(AppIcons.icon_profile),
            ),
          ),
          SizedBox(width: 24),
        ],
        title: Text(
          "Favourites",
          style: AppTextStyle.H2.copyWith(color: AppColors.wihte),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImage.background1),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 16,
                      color: AppColors.pureBlack,
                      blurStyle: BlurStyle.outer,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(
                      height: 60,
                      width: 60,
                      child: Image.asset(AppImage.property1),
                    ),
                    SizedBox(width: 12),
                    Column(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 200,
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Mars",
                                    style: AppTextStyle.H6.copyWith(
                                      color: AppColors.accent,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: SizedBox(
                                      height: 24,
                                      child: Image.asset(AppIcons.icon_fav),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 200,
                              child: Text(
                                "Venus is the second planet from the Sun and is Earth's closest planetary neighbor.",
                                style: AppTextStyle.text.copyWith(
                                  overflow: TextOverflow.clip,
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            SizedBox(
                              width: 200,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    "Details",
                                    style: AppTextStyle.text.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_right_alt_sharp,
                                    color: AppColors.accent,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
