import 'package:cosmic_app/core/assets/app_icons.dart';
import 'package:cosmic_app/core/assets/app_image.dart';
import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:cosmic_app/core/themes/app_textStyle.dart';
import 'package:cosmic_app/futures/profile/presintation/cubit/profile_cubit.dart';
import 'package:cosmic_app/futures/profile/presintation/cubit/profile_state.dart';
import 'package:cosmic_app/futures/profile/presintation/pages/widgets/progress_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().getUser();
  }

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
        backgroundColor: Colors.black54,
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
              onTap: () {
                Navigator.pop(context);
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
                child: Image.asset(AppIcons.bar_icon_back),
              ),
            ),
          ],
        ),
        title: Text(
          "My Profile",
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
          child: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is ProfielLoading) {
                return Center(
                  child: CircularProgressIndicator(color: AppColors.wihte),
                );
              } else if (state is ProfielError) {
                return Center(child: Text(state.error, style: AppTextStyle.H1));
              } else if (state is ProfielSuccess) {
                return ListView(
                  children: [
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 24,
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                height: 64,
                                width: 64,
                                child: CircleAvatar(
                                  radius: 32,
                                  backgroundColor: AppColors.wihte,
                                  child: CircleAvatar(
                                    backgroundColor: AppColors.darkBG,
                                    radius: 30,
                                    foregroundImage: AssetImage(
                                      AppImage.property3,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              SizedBox(
                                width: 180,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      state.messege.name.toString(),
                                      style: AppTextStyle.H6.copyWith(
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      "Space adventurer",
                                      style: AppTextStyle.text.copyWith(
                                        color: AppColors.wihte,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Image.asset(AppIcons.bar_icon_edit),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ProgressBox(user: state.messege),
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
