import 'package:app_bocks/Components/BackButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NovelDetailsHeader extends StatelessWidget {
  final String coverUrl;
  final String title;
  final String author;
  final String description;
  final String rating;
  final String pages;
  final String langugae;
  final String audioLen;
  const NovelDetailsHeader(
      {super.key,
      required this.coverUrl,
      required this.title,
      required this.author,
      required this.description,
      required this.rating,
      required this.pages,
      required this.langugae,
      required this.audioLen});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 50),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyBackButton(),
            SvgPicture.asset(
              "Assets/Icons/heart.svg",
            // color: Theme.of(context).colorScheme.background,
            ),
          ],
        ),
        SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    coverUrl,
                    width: 190,
                    height: 240, // Set a fixed height
                    fit: BoxFit.cover, // Ensure the image covers the container
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.broken_image, size: 80);
                    },
                  ),
                ),
          ],
        ),
        SizedBox(height: 30),
        Text(
          title,
          maxLines: 1,
          textAlign: TextAlign.center,
        ),
        Text(
          "Author : $author",
        ),
        SizedBox(height: 10),
        Text(
          description,
          maxLines: 2,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Text(
                  "Rating",
                ),
                Text(
                  rating,
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  "Pages",
                ),
                Text(
                  pages,
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  "Language",
                    
                ),
                Text(
                  langugae,
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  "Audio",
                 
                ),
                Text(
                  audioLen,
                  
                ),
              ],
            ),
          ],
        )
      ],
    );
  }
}