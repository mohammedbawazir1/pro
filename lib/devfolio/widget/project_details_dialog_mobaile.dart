import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProjectDetailsDialogMobile extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<String> subImages;

  const ProjectDetailsDialogMobile({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.subImages,
  }) : super(key: key);

  @override
  State<ProjectDetailsDialogMobile> createState() =>
      _ProjectDetailsDialogMobileState();
}

class _ProjectDetailsDialogMobileState
    extends State<ProjectDetailsDialogMobile> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  void _nextImage() {
    if (_currentIndex < widget.subImages.length - 1) {
      _currentIndex++;
      _pageController.animateToPage(
        _currentIndex,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {});
    }
  }

  void _previousImage() {
    if (_currentIndex > 0) {
      _currentIndex--;
      _pageController.animateToPage(
        _currentIndex,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(10),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(widget.subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey[700])),
              const SizedBox(height: 16),
              if (widget.subImages.isNotEmpty)
                SizedBox(
                  height: 200,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PageView.builder(
                        controller: _pageController,
                        itemCount: widget.subImages.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: widget.subImages[index],
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                      Positioned(
                        left: 0,
                        child: IconButton(
                          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
                          onPressed: _previousImage,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: IconButton(
                          icon: Icon(Icons.arrow_forward_ios,
                              color: Colors.black),
                          onPressed: _nextImage,
                        ),
                      ),
                    ],
                  ),
                )
              else
                const Text("لا توجد صور فرعية"),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("إغلاق"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
