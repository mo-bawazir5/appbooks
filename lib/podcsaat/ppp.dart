import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PodcastListPage extends StatelessWidget {
  final String radioId;
  PodcastListPage({required this.radioId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('بودكاستات الإذاعة')),
      body: Obx(() {
        final podcasts = Get.find<PodcastController>().podcasts.where((podcast) => podcast.stationId == radioId).toList();

        if (podcasts.isEmpty) {
          return Center(child: Text('لا توجد بودكاستات متاحة'));
        }

        return ListView.builder(
          itemCount: podcasts.length,
          itemBuilder: (context, index) {
            final podcast = podcasts[index];
            return ListTile(
              title: Text(podcast.title),
              subtitle: Text(podcast.description),
              onTap: () {
                // التعامل مع التفاعل عند النقر على بودكاست
              },
            );
          },
        );
      }),
    );
  }
}
