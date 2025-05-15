import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_theme.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/utils/utils.dart';
import 'package:prtofolio/devfolio/widget/social_links.dart';

class HomeMobile extends StatelessWidget {
  const HomeMobile({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return SizedBox(
      height: size.height * 1.02,
      child: Stack(
        children: [
          Positioned(
            bottom: 0.0,
            right: -AppDimensions.normalize(25),
            child: Opacity(
              opacity: 0.9,
              child: Image.asset(
                StaticUtils.blackWhitePhoto,
                height: AppDimensions.normalize(150),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.fromLTRB(
              AppDimensions.normalize(10),
              AppDimensions.normalize(40),
              0,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "مرحبا بك! ",
                      style: AppText.b2!.copyWith(
                        fontFamily: 'Tajawal',
                      ),
                    ),
                    Space.x!,
                    Image.asset(
                      StaticUtils.hi,
                      height: AppDimensions.normalize(10),
                    ),
                  ],
                ),
                Space.y!,
                Text(
                  "محمد ",
                  style: AppText.h3!.copyWith(
                    fontFamily: 'Tajawal',
                    fontWeight: FontWeight.w100,
                  ),
                ),
                Text(
                  "باوزير",
                  style: AppText.h3b!.copyWith(
                    fontFamily: 'Tajawal',
                    height: 1,
                  ),
                ),
                Space.y!,
                Row(
                  children: [
                    Icon(
                      Icons.play_arrow_rounded,
                      color: AppTheme.c!.primary!,
                    ),
                    AnimatedTextKit(
                      animatedTexts: [
                        TyperAnimatedText(
                          "مطور تطبيقات فلاتر" ,
                          speed: const Duration(milliseconds: 50),
                          textStyle: AppText.b1!.copyWith(
    fontFamily: 'Tajawal', // ← أو أي خط أضفته مثل 'reem'
  ),
                      
                        ),
                        TyperAnimatedText(
                          'مصمم واجهات',
                          speed: const Duration(milliseconds: 50),
                          textStyle: AppText.b1!.copyWith(
    fontFamily: 'Tajawal', // ← أو أي خط أضفته مثل 'reem'
  ),
                        ),
                        TyperAnimatedText(
                          'تعامل مع الداتابيس',
                          speed: const Duration(milliseconds: 50),
                          textStyle: AppText.b1!.copyWith(
    fontFamily: 'Tajawal', // ← أو أي خط أضفته مثل 'reem'
  ),
                        ),
                      ],
                      repeatForever: true,
                      isRepeatingAnimation: true,
                    ),
                  ],
                ),
                Space.y!,
                const SocialLinks(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
