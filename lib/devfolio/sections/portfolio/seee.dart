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
            const CustomSectionHeading(text: "\nمعرض اعمالي"),
            const CustomSectionSubHeading(
              text: "هنا بعض المشاريع والاعمال البسيطة :)\n\n",
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 50.0, vertical: 20.0),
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
                      final data =
                          projects[index].data() as Map<String, dynamic>;
                      return ProjectCard(
                        banner: data['mainImage'],
                        projectTitle: data['title'],
                        projectDescription: data['subtitle'],
                        projectLink: data['apkUrl'],
                        subImages: List<String>.from(data['subImages'] ?? []),
                        fullDescription: data['description'] ?? '',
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
  final List<String> subImages;
  final String fullDescription;
  final bool showButtonsAlways; // <== أضف هذا

  const ProjectCard({
    Key? key,
    this.banner,
    this.projectLink,
    required this.projectTitle,
    required this.projectDescription,
    required this.subImages,
    required this.fullDescription,
    this.showButtonsAlways = false, // <== القيمة الافتراضية
  }) : super(key: key);

  @override
  _ProjectCardState createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: (isHover ? Colors.blue : Colors.black).withAlpha(100),
              blurRadius: 12.0,
              offset: const Offset(0.0, 0.0),
            ),
          ],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              widget.banner!,
              fit: BoxFit.cover,
            ),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: widget.showButtonsAlways || isHover ? 1.0 : 0.0,

              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.projectTitle,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.projectDescription,
                      style: TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () async {
                        final url = widget.projectLink;
                        if (url != null && await canLaunch(url)) {
                          await launch(url);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                      ),
                      child: const Text("تنزيل APK"),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return ProjectDetailsDialog(
                              title: widget.projectTitle,
                              subtitle: widget.projectDescription,
                              subImages: widget.subImages,
                            );
                          },
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      child: const Text("عرض المشروع"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectDetailsDialog extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<String> subImages;

  const ProjectDetailsDialog({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.subImages,
  }) : super(key: key);

  @override
  _ProjectDetailsDialogState createState() => _ProjectDetailsDialogState();
}

class _ProjectDetailsDialogState extends State<ProjectDetailsDialog> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.8);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPreviousImage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentPage--;
      });
    }
  }

  void _goToNextImage() {
    if (_currentPage < widget.subImages.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {
        _currentPage++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(30),
      child: Container(
        width: 1100, // تكبير النافذة
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.subImages.isNotEmpty)
              SizedBox(
                height: 400, // حجم الصور
                child: Stack(
                  children: [
                    PageView.builder(
                      itemCount: widget.subImages.length,
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CachedNetworkImage(
                              imageUrl: widget.subImages[index],
                              fit: BoxFit.contain,
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned(
                        left: 10,
                        top: 160,
                        child: IconButton(
                          icon: Icon(Icons.arrow_back, color: Colors.black),
                          onPressed: _goToPreviousImage,
                          iconSize: 30,
                        )),
                    Positioned(
                      right: 10,
                      top: 160,
                      child: IconButton(
                      icon: Icon(Icons.arrow_forward, color: Colors.black),
                        onPressed: _goToNextImage,
                        iconSize: 30,
                      ),
                    ),
                  ],
                ),
              )
            else
              const Text("لا توجد صور لهذا المشروع"),
            const SizedBox(height: 20),
            Text(
              widget.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              widget.subtitle,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.center,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("إغلاق"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
