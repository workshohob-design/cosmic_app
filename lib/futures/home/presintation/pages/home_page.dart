import 'package:cosmic_app/core/assets/app_icons.dart';
import 'package:cosmic_app/core/assets/app_image.dart';
import 'package:cosmic_app/core/routes/app_pages.dart';
import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:cosmic_app/core/themes/app_textStyle.dart';
import 'package:cosmic_app/futures/home/presintation/cubit/home_cubit.dart';
import 'package:cosmic_app/futures/home/presintation/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getPlanets();
  }

  int i = 0;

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
        title: Column(
          children: [
            Text(
              "Milky Way",
              style: AppTextStyle.text.copyWith(color: AppColors.stroke),
            ),
            Text(
              "Solar System",
              style: AppTextStyle.H2.copyWith(color: AppColors.wihte),
            ),
          ],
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
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading) {
                return Center(
                  child: CircularProgressIndicator(color: AppColors.wihte),
                );
              } else if (state is HomeError) {
                return Center(child: Text(state.error, style: AppTextStyle.H1));
              } else if (state is HomeSuccess) {
                return ListView(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: 92,
                          child: ListView.builder(
                            itemCount: state.messege.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  i = index;
                                  setState(() {});
                                },
                                child: Container(
                                  margin: EdgeInsets.only(
                                    top: 20,
                                    bottom: 24,
                                    left: index == 0 ? 24 : 6,
                                    right: index == 9 ? 24 : 6,
                                  ),
                                  height: 48,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(44),
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 16,
                                        color: AppColors.pureBlack,
                                        blurStyle: BlurStyle.outer,
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        AppImage.property1,
                                        fit: BoxFit.cover,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        state.messege[index].title,
                                        style: AppTextStyle.text.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppPages.details,
                              arguments: state.messege[i],
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            margin: EdgeInsets.symmetric(horizontal: 24),
                            padding: EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 20,
                            ),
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
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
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
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              state.messege[i].title,
                                              style: AppTextStyle.H6.copyWith(
                                                color: AppColors.accent,
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            SizedBox(
                                              width: 200,
                                              child: Text(
                                                state.messege[i].about,
                                                style: AppTextStyle.text
                                                    .copyWith(
                                                      overflow:
                                                          TextOverflow.clip,
                                                    ),
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            SizedBox(
                                              width: 200,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    "Details",
                                                    style: AppTextStyle.text
                                                        .copyWith(
                                                          fontWeight:
                                                              FontWeight.w700,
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
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 26),
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(
                            horizontal: 24,
                          ).copyWith(bottom: 24),

                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 20,
                          ),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Solar System", style: AppTextStyle.H6),
                              SizedBox(height: 16),
                              Text(
                                state.messege[i].solar_system,
                                style: AppTextStyle.text.copyWith(
                                  overflow: TextOverflow.clip,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
