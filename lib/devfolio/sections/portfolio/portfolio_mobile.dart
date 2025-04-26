import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/widget/custom_text_heading.dart';
import 'package:prtofolio/devfolio/widget/project_card.dart';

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
            const CustomSectionHeading(text: "\nPortfolio"),
            const CustomSectionSubHeading(
              text: "Here are few samples of my previous work :)\n\n",
            ),
            CarouselSlider.builder(
              itemCount: projects.length,
              itemBuilder: (BuildContext context, int itemIndex, int i) {
                final data = projects[i].data() as Map<String, dynamic>;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  child: ProjectCard(
                    banner: data['mainImage'],
                    projectTitle: data['title'],
                    projectDescription: data['subtitle'],
                 //   projectLink: data['apkUrl'],
                  ),
                );
              },
              options: CarouselOptions(
                height: height * 0.4,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                enlargeCenterPage: true,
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
                  'See More',
                  style: AppText.l1b,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
