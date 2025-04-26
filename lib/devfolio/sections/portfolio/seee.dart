import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prtofolio/devfolio/widget/custom_text_heading.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_theme.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/provider/app_provider.dart';

class ProjectsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 1,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 20.0,
                      crossAxisSpacing: 20.0,
                      childAspectRatio: 1.10,
                    ),
                    itemCount: projects.length,
                    itemBuilder: (context, index) {
                      final data = projects[index].data() as Map<String, dynamic>;
                      return ProjectCard(
                        banner: data['mainImage'],
                        projectTitle: data['title'],
                        projectDescription: data['subtitle'],
                        projectLink: data['apkUrl'],
                      );
                    },
                  ),
                ),
              ),
            ),
            
          ],
        );
      },
    );
  }
}

class ProjectCard extends StatefulWidget {
  final String? banner;
  final String? projectLink;
  final String projectTitle;
  final String projectDescription;

  const ProjectCard({
    Key? key,
    this.banner,
    this.projectLink,
    required this.projectTitle,
    required this.projectDescription,
  }) : super(key: key);

  @override
  _ProjectCardState createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return MouseRegion(
      onEnter: (_) {
        setState(() {
          isHover = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHover = false;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: Space.h,
        padding: Space.all(),
        width: AppDimensions.normalize(150),
        height: isHover
            ? AppDimensions.normalize(300) // زيادة الارتفاع عند hover
            : AppDimensions.normalize(200), // ارتفاع أقل بدون hover
        decoration: BoxDecoration(
          color: appProvider.isDark ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isHover
              ? [
                  BoxShadow(
                    color: AppTheme.c!.primary!.withAlpha(100),
                    blurRadius: 12.0,
                    offset: const Offset(0.0, 0.0),
                  )
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withAlpha(100),
                    blurRadius: 12.0,
                    offset: const Offset(0.0, 0.0),
                  )
                ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // الصورة التي تغطي البطاقة بالكامل
            Image.network(
              widget.banner!,
              fit: BoxFit.cover,
            ),
            // المحتويات التي تظهر عند التمرير (hover)
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: isHover ? 1.0 : 0.0, // التحكم في الشفافية
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: height * 0.02), // مسافة صغيرة
                  Text(
                    widget.projectTitle,
                    style: AppText.b2b,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: height * 0.01),
                  Text(
                    widget.projectDescription,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: height * 0.01),
                 ElevatedButton(
                    onPressed: () async {
                      final url = widget.projectLink; // استخدام projectLink
                      if (url != null && await canLaunch(url)) {
                        await launch(url);
                      } else {
                        throw 'Could not launch $url';
                      }
                    },
                    child: Text('Download APK'),
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10), backgroundColor: Colors.blueAccent),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
