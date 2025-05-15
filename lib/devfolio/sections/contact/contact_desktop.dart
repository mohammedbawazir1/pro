import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/animations/bottom_animation.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/utils/contact_utils.dart';
import 'package:prtofolio/devfolio/widget/contect_card.dart';
import 'package:prtofolio/devfolio/widget/custom_text_heading.dart';
import 'package:prtofolio/devfolio/widget/project_card.dart';

class ContactDesktop extends StatelessWidget {
  const ContactDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Space.all(1, 1),
      child: Column(
        children: [
          const CustomSectionHeading(
            text: "\nللتواصل بنا ",
          ),
        //  const CustomSectionSubHeading(
         //   text: "Let's build something together :)\n\n",
        //  ),
          Space.y!,
          Wrap(
              alignment: WrapAlignment.center,
              runSpacing: AppDimensions.normalize(10),
              children: ContactUtils.contactIcon
                  .asMap()
                  .entries
                  .map((e) => WidgetAnimator(
                        child: ContectCard(
                          projectIconData: e.value,
                          projectTitle: ContactUtils.titles[e.key],
                          projectDescription: ContactUtils.details[e.key],
                        ),
                      ))
                  .toList()),
        ],
      ),
    );
  }
}
