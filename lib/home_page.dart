import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final Function(String) onImageTap;

  const HomePage({
    super.key,
    required this.onImageTap,
  });

  static const List<String> images = [
    'assets/images/kelinci.jpg',
    'assets/images/kucing.jpg',
    'assets/images/anjing.jpg',
    'assets/images/burung.jpg',
    'assets/images/gajah.jpg',
    'assets/images/hiu.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                onImageTap(images[index]);
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}