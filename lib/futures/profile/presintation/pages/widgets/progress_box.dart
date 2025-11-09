import 'package:cosmic_app/core/themes/app_colors.dart';
import 'package:cosmic_app/core/themes/app_textStyle.dart';
import 'package:cosmic_app/futures/auth/data/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class ProgressBox extends StatefulWidget {
  const ProgressBox({super.key, required this.user});
  final UserModel user;

  @override
  State<ProgressBox> createState() => _ProgressBoxState();
}

class _ProgressBoxState extends State<ProgressBox> {
  bool showPlanetaryProgress = true;
  bool showInRating = true;
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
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
        children: [
          Row(
            children: [
              Switch(
                value: showPlanetaryProgress,
                inactiveTrackColor: Colors.transparent,
                activeTrackColor: AppColors.accent,
                inactiveThumbColor: AppColors.wihte,
                activeColor: AppColors.darkBG,
                onChanged: (v) => setState(() => showPlanetaryProgress = v),
              ),
              const SizedBox(width: 8),
              Text(
                "Show planetary progress",
                style: AppTextStyle.text.copyWith(fontWeight: FontWeight.w500),
              ),
            ],
          ),
          SizedBox(height: 32),
          showPlanetaryProgress == true
              ? SizedBox(
                  height: 260,
                  width: 260,
                  child: CircularPercentIndicator(
                    radius: 130,
                    circularStrokeCap: CircularStrokeCap.round,
                    lineWidth: 20,
                    percent: widget.user.progress / 100,
                    progressBorderColor: AppColors.stroke,
                    backgroundColor: AppColors.stroke,
                    fillColor: Colors.transparent,
                    linearGradient: AppColors.gridient,
                    center: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 70,
                          child: Text(
                            "Personal progress",
                            style: AppTextStyle.H6.copyWith(
                              overflow: TextOverflow.clip,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "${widget.user.progress}%",
                          style: AppTextStyle.H1.copyWith(
                            color: AppColors.textblue,
                            fontSize: 64,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : SizedBox(),
          SizedBox(height: 32),
          CheckboxListTile(
            value: showInRating,
            onChanged: (value) {
              showInRating = !showInRating;
              setState(() {});
            },
            controlAffinity:
                ListTileControlAffinity.leading, // 👈 checkbox on left
            checkColor: AppColors.accent,
            activeColor: AppColors.darkBG,
            title: Text("Show me in Planet Rating", style: AppTextStyle.H6),
          ),
          CheckboxListTile(
            value: notifications,
            onChanged: (value) {
              notifications = !notifications;
              setState(() {});
            },
            controlAffinity:
                ListTileControlAffinity.leading, // 👈 checkbox on left

            checkColor: AppColors.accent,
            activeColor: AppColors.darkBG,
            title: Text("Notifications", style: AppTextStyle.H6),
          ),
        ],
      ),
    );
  }
}
