import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_theme.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/constants.dart';
import 'package:prtofolio/devfolio/utils/about_utils.dart';
import 'package:prtofolio/devfolio/utils/utils.dart';
import 'package:prtofolio/devfolio/utils/work_utils.dart';
import 'package:prtofolio/devfolio/widget/about_me_data.dart';
import 'package:prtofolio/devfolio/widget/community_button.dart';
import 'package:prtofolio/devfolio/widget/custom_text_heading.dart';
import 'package:prtofolio/devfolio/widget/tech_widget.dart';

import 'package:universal_html/html.dart' as html;

class AboutDesktop extends StatelessWidget {
  const AboutDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Container(
      padding: Space.h,
      child: Column(
        children: [
          Text(
            'حول',
            style: AppText.h1!.copyWith(fontFamily: 'Tajawal', fontSize: 30),
          ),
          const CustomSectionSubHeading(
            text: 'لتعرفني اكثر :)',
          ),
          Space.y1!,
          Row(
            children: [
              ////لازم تغيير صفحه حووول  هنا
              Expanded(
                child: Image.asset(
                  StaticUtils.coloredPhoto,
                  height: height * 0.7,
                ),
              ),
              Expanded(
                flex: width < 1230 ? 2 : 1,
                child: Container(
                  padding: EdgeInsets.only(left: width < 1230 ? 25.0 : 0),
                  child: Column(
                    children: [
                      Text(
                        textAlign: TextAlign.center,
                        'مين اناا ؟',
                        style: AppText.b1!.copyWith(
                          color: AppTheme.c!.primary,
                        ),
                      ),
                      Space.y1!,
                      Text(
                        textAlign: TextAlign.end,
                        AboutUtils.aboutMeHeadline,
                        style: AppText.b1b!.copyWith(
                          fontFamily: 'Tajawal',
                        ),
                      ),
                      Space.y!,
                      Text(
                        AboutUtils.aboutMeDetail,
                        style: AppText.b2!.copyWith(
                          height: 2,
                          letterSpacing: 1.1,
                          fontFamily: 'Tajawal',
                          fontSize: AppDimensions.normalize(5),
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      Space.y!,
                      Divider(
                        color: Colors.grey[800],
                        thickness: AppDimensions.normalize(0.5),
                      ),
                      Space.y!,
                      Text(
                        ': تقنيات اشتغلت مع ',
                        style: AppText.l1!.copyWith(
                          fontFamily: 'Tajawal',
                          color: AppTheme.c!.primary,
                        ),
                      ),
                      Space.y!,
                      Row(
                        children: kTools
                            .map((e) => ToolTechWidget(
                                  techName: e,
                                ))
                            .toList(),
                      ),
                      Space.y!,
                      Divider(
                        color: Colors.grey[800],
                        thickness: AppDimensions.normalize(0.5),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      const Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              AboutMeData(
                                data: "ايميل",
                                information: "mohammed.bawa@hotmail.com",
                              ),
                              //  AboutMeData(
                              //   data: "العمر",
                              //  information: "24",
                              //   ),
                            ],
                          ),
                          Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AboutMeData(
                                data: "الاسم",
                                information: "محمد باوزير",
                              ),
                              //  AboutMeData(
                              //  data: "من",
                              //   information: "السعودية",
                              //  ),
                            ],
                          ),
                        ],
                      ),
                      //
                      /*
                      Space.y1!,
                      Row(
                        children: [
                          SizedBox(
                            height: AppDimensions.normalize(13),
                            width: AppDimensions.normalize(40),
                            child: OutlinedButton(
                              onPressed: () =>
                                  html.window.open(StaticUtils.resume, 'pdf'),
                              child: const Text(
                                "MyCV",
                              ),
                            ),
                          ),
                          Space.x1!,
                          Container(
                            color: Colors.grey[900]!,
                            width: AppDimensions.normalize(30),
                            height: AppDimensions.normalize(0.5),
                          ),
                          ...WorkUtils.logos.asMap().entries.map(
                                (e) => Expanded(
                                  child: CommunityIconBtn(
                                    icon: e.value,
                                    link: WorkUtils.communityLinks[e.key],
                                    height:
                                        WorkUtils.communityLogoHeight[e.key],
                                  ),
                                ),
                              )
                        ],
                      ),
                      */
                    ],
                  ),
                ),
              ),
              Container(
                width: width < 1230 ? width * 0.05 : width * 0.1,
              ),
            ],
          )
        ],
      ),
    );
  }
}
