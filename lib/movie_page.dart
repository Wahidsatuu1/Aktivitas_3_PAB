import 'package:flutter/material.dart';

class MoviePage extends StatelessWidget {
  final String imageUrl;

  const MoviePage({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: imageUrl.isEmpty
            ? const Text(
                'Pilih gambar dari Home',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(12),
                      child: Image.asset(
                        imageUrl,
                        width: 250,
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Play'),
                  ),
                ],
              ),
      ),
    );
  }
}