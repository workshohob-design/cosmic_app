import 'package:cosmic_app/core/assets/app_icons.dart';
import 'package:cosmic_app/core/assets/app_image.dart';
import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:cosmic_app/core/themes/app_textStyle.dart';
import 'package:cosmic_app/futures/home/data/model/palnet_model.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, required this.planet});
  final PalnetModel planet;

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        leadingWidth: 72,
        toolbarHeight: 84,
        backgroundColor: Colors.transparent,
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
                  color: Colors.black26,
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
        actions: [
          InkWell(
            borderRadius: BorderRadius.circular(44),
            onTap: () {},
            child: Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: Colors.black26,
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
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height / 1.3,
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28),
                        topRight: Radius.circular(28),
                      ),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 16,
                          color: AppColors.pureBlack,
                          blurStyle: BlurStyle.outer,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 60),
                        Text(widget.planet.title, style: AppTextStyle.H1),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 48,
                                  width: 48,
                                  child: Image.asset(AppIcons.mass),
                                ),
                                SizedBox(height: 4),
                                Text("Mass", style: AppTextStyle.text),
                                Text("(1024kg)", style: AppTextStyle.text),
                                SizedBox(height: 4),
                                Text(
                                  widget.planet.mass.toString(),
                                  style: AppTextStyle.H2,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 48,
                                  width: 48,
                                  child: Image.asset(AppIcons.gravity),
                                ),
                                SizedBox(height: 4),
                                Text("Gravity", style: AppTextStyle.text),
                                Text("(m/s2)", style: AppTextStyle.text),
                                SizedBox(height: 4),
                                Text(
                                  widget.planet.gravity.toString(),
                                  style: AppTextStyle.H2,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 48,
                                  width: 48,
                                  child: Image.asset(AppIcons.day),
                                ),
                                SizedBox(height: 4),
                                Text("Day", style: AppTextStyle.text),
                                Text("(hours)", style: AppTextStyle.text),
                                SizedBox(height: 4),
                                Text(
                                  widget.planet.day.toString(),
                                  style: AppTextStyle.H2,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 48,
                                  width: 48,
                                  child: Image.asset(AppIcons.velocity),
                                ),
                                SizedBox(height: 4),
                                Text("Esc. Velocity", style: AppTextStyle.text),
                                Text("(km/s)", style: AppTextStyle.text),
                                SizedBox(height: 4),
                                Text(
                                  widget.planet.velocity.toString(),
                                  style: AppTextStyle.H2,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 48,
                                  width: 48,
                                  child: Image.asset(AppIcons.temp),
                                ),
                                SizedBox(height: 4),
                                Text("Mean", style: AppTextStyle.text),
                                Text("Temp (C)", style: AppTextStyle.text),
                                SizedBox(height: 4),
                                Text(
                                  widget.planet.mean_temp.toString(),
                                  style: AppTextStyle.H2,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 48,
                                  width: 48,
                                  child: Image.asset(AppIcons.distance),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Distance from ",
                                  style: AppTextStyle.text,
                                ),
                                Text("Sun (106 km)", style: AppTextStyle.text),
                                SizedBox(height: 4),
                                Text(
                                  widget.planet.distance_from_sun.toString(),
                                  style: AppTextStyle.H2,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              InkWell(
                                borderRadius: BorderRadius.circular(44),
                                onTap: () {},
                                child: Container(
                                  height: 48,
                                  width: 146,
                                  decoration: BoxDecoration(
                                    gradient: AppColors.gridient,
                                    borderRadius: BorderRadius.circular(44),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Visit",
                                      style: AppTextStyle.H2.copyWith(
                                        color: AppColors.wihte,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                left: (MediaQuery.sizeOf(context).width / 2) - 60,
                bottom: (MediaQuery.sizeOf(context).height / 1.3) - 60,
                child: SizedBox(
                  height: 120,
                  width: 120,
                  child: Image.asset(AppImage.property1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
