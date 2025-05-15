import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:prtofolio/devfolio/widget/project_details_dialog_mobaile.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';

class ProjectCardMobile extends StatefulWidget {
  final String? banner;
  final String? projectLink;
  final String projectTitle;
  final String projectDescription;
  final List<String> subImages;

  const ProjectCardMobile({
    Key? key,
    this.banner,
    this.projectLink,
    required this.projectTitle,
    required this.projectDescription,
    required this.subImages,
  }) : super(key: key);

  @override
  _ProjectCardMobileState createState() => _ProjectCardMobileState();
}

class _ProjectCardMobileState extends State<ProjectCardMobile> {
  bool _showButtons = false;

  void _toggleButtons() {
    setState(() {
      _showButtons = !_showButtons;
    });
  }

  Future<void> _launchURL(BuildContext context) async {
    final url = widget.projectLink;
    if (url != null && await canLaunch(url)) {
      await launch(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يمكن فتح الرابط')),
      );
    }
  }

  void _showDetailsDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return ProjectDetailsDialogMobile(
          title: widget.projectTitle,
          subtitle: widget.projectDescription,
          subImages: widget.subImages,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: _toggleButtons,
      child: Card(
        elevation: 6,
        margin: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.banner != null)
                  CachedNetworkImage(
                    imageUrl: widget.banner!,
                    height: height * 0.2,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                Padding(
                  padding: const EdgeInsets.all(0),
                  child: Column(
                    children: [
                      Text(widget.projectTitle,
                          style: AppText.b1b, textAlign: TextAlign.center),
                      const SizedBox(height: 8),
                      Text(widget.projectDescription,
                          style: AppText.b2, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ],
            ),

            // زرّين في المنتصف كطبقة عند الضغط
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _showButtons ? 1.0 : 0.0,
              child: _showButtons
                  ? Positioned.fill(
                      child: Container(
                        color: Colors.black.withOpacity(0.6),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ElevatedButton.icon(
                                onPressed: _showDetailsDialog,
                                icon: const Icon(Icons.visibility),
                                label: const Text("عرض المشروع"),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green),
                              ),
                              const SizedBox(height: 12),
                              ElevatedButton.icon(
                                onPressed: () => _launchURL(context),
                                icon: const Icon(Icons.download),
                                label: const Text("تنزيل APK"),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueAccent),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
