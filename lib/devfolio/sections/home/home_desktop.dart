import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/animations/entrance_fader.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_theme.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/utils/utils.dart';
import 'package:prtofolio/devfolio/widget/social_links.dart';

class HomeDesktop extends StatelessWidget {
  const HomeDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      height: size.height * 1.025,
      padding: Space.h,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            right: 60,
            child: Opacity(
              opacity: 0.9,
              child: EntranceFader(
                offset: const Offset(0, 0),
                delay: const Duration(seconds: 1),
                duration: const Duration(milliseconds: 800),
                child: Image.asset(
                  StaticUtils.blackWhitePhoto,
                  height: size.width < 1200
                      ? size.height * 0.8
                      : size.height * 0.85,
                ),
              ),
            ),
          ),
          Positioned(
            left: 130,
            bottom: 40,
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'مرحبا بك في صفحتي الشخصية',
                        style: TextStyle(fontFamily: 'Tajawal', fontSize: 30),
                      ),
                      EntranceFader(
                        offset: const Offset(0, 0),
                        delay: const Duration(seconds: 2),
                        duration: const Duration(milliseconds: 800),
                        child: Image.asset(
                          StaticUtils.hi,
                          height: AppDimensions.normalize(12),
                        ),
                      ),
                    ],
                  ),
                  Space.y1!,
                  Text(
                    "محمد",
                    style: AppText.h1!.copyWith(
                      fontFamily: 'Tajawal',
                      fontSize: AppDimensions.normalize(25),
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  Text(
                    "باوزير",
                    style: AppText.h1b!.copyWith(
                        fontSize: AppDimensions.normalize(25),
                        height: 1,
                        fontFamily: 'Tajawal'),
                  ),
                  EntranceFader(
                    offset: const Offset(-10, 0),
                    delay: const Duration(seconds: 1),
                    duration: const Duration(milliseconds: 800),
                    child: Row(
                      children: [
                        Icon(
                          Icons.play_arrow_rounded,
                          color: AppTheme.c!.primary!,
                        ),
                        AnimatedTextKit(
                          animatedTexts: [
                            TyperAnimatedText(
                              ' مطور تطبيقات فلاتر',
                              speed: const Duration(milliseconds: 50),
                              textStyle: AppText.b1!.copyWith(
                                fontFamily:
                                    'Tajawal', // ← أو أي خط أضفته مثل 'reem'
                              ),
                            ),
                            TyperAnimatedText(
                              'مصمم واجهات',
                              speed: const Duration(milliseconds: 50),
                              textStyle: AppText.b1!.copyWith(
                                fontFamily:
                                    'Tajawal', // ← أو أي خط أضفته مثل 'reem'
                              ),
                            ),
                            TyperAnimatedText(
                              'تعامل مع الداتابيس',
                              speed: const Duration(milliseconds: 50),
                              textStyle: AppText.b1!.copyWith(
                                fontFamily:
                                    'Tajawal', // ← أو أي خط أضفته مثل 'reem'
                              ),
                            ),
                          ],
                          isRepeatingAnimation: true,
                        ),
                      ],
                    ),
                  ),
                  Space.y2!,
                  const SocialLinks(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
