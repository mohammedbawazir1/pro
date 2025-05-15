import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/widget/custom_text_heading.dart';
import 'package:prtofolio/devfolio/widget/project_card.dart';
import 'package:prtofolio/devfolio/widget/project_card_mobile.dart';

/////////////////////////////////////
class ProjectsSectionMobile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('projects')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error loading projects"));
        }

        final projects = snapshot.data?.docs ?? [];

        return Column(
          children: [
            const CustomSectionHeading(text: "\nمعرض اعمالي"),
            const CustomSectionSubHeading(
              text: "هنا بعض المشاريع واعمالي البسيطة :)\n\n",
            ),
            CarouselSlider.builder(
              itemCount: projects.length,
              itemBuilder: (BuildContext context, int itemIndex, int i) {
                final data = projects[i].data() as Map<String, dynamic>;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  child: SizedBox(
                    height: height * 0.50,
                    child: ProjectCardMobile(
                      banner: data['mainImage'],
                      projectTitle: data['title'],
                      projectDescription: data['subtitle'],
                      projectLink: data['apkUrl'],
                      subImages: List<String>.from(data['subImages'] ?? []),
                    ),
                  ),
                );
              },
              options: CarouselOptions(
                height: height * 0.45,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                // argeCenterPage: true,
                autoPlayCurve: Curves.fastOutSlowIn,
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                enableInfiniteScroll: false,
              ),
            ),
            Space.y!,
            SizedBox(
              height: AppDimensions.normalize(14),
              width: AppDimensions.normalize(50),
              child: OutlinedButton(
                onPressed: () {
                  // يمكنك تحديد رابط هنا حسب المطلوب
                },
                child: Text(
                  'روؤية المزيد',
                  //  style: AppText.l1b,
                  style: TextStyle(fontFamily: 'Tajawal'),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
