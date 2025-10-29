import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class CarouselPage extends StatelessWidget {
  CarouselPage({super.key});

  // Gambar besar
  final String mainImage =
'https://assets.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/akuratco/images/akurat_20200128112611_9uiNru.jpg';
  // Gambar trending
  final List<String> trendingImages = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR1_-ZMZCtMuPJmxev_ZVAIY1XhXSFG-x4qqQ&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQlqXXO7bAMw13s3KPpZeH6qSh4n_FBRfAk1A&s',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Carousel Demo')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar besar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  mainImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 400,
                ),
              ),
            ),

            // Label Trending
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Trending',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 8),

            // Carousel trending horizontal
            CarouselSlider(
              items: trendingImages.map((url) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      url,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                height: 180,
                autoPlay: true,
                enlargeCenterPage: true,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
