import 'package:app_bocks/podcsaat/admin-edit.dart';
import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminShowPodcastsPage extends StatelessWidget {
  final PodcastController podcastController = Get.put(PodcastController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('عرض جميع البودكاستات')),
      body: Obx(() {
        if (podcastController.podcasts.isEmpty) {
          return Center(child: Text('لا توجد بودكاستات متاحة.'));
        } else {
          return ListView.builder(
            itemCount: podcastController.podcasts.length,
            itemBuilder: (context, index) {
              var podcast = podcastController.podcasts[index];
              return Dismissible(
                key: Key(podcast.id),
                direction: DismissDirection.endToStart,
                onDismissed: (direction) {
                  podcastController.confirmDeletePodcast(podcast);
                },
                background: Container(
                  color: Colors.red,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Icon(Icons.delete, color: Colors.white),
                    ),
                  ),
                ),
                child: ListTile(
                  leading: Image.network(
                    podcast.coverUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(podcast.title),
                  subtitle: Text(podcast.description),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                     IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          Get.to(() => EditPodcastPage(podcast: podcast));
                        },
                      ),

                      IconButton(
                        icon: Icon(Icons.play_arrow),
                        onPressed: () {
                          podcastController.playPodcast(podcast.audioUrl);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.pause),
                        onPressed: () {
                          podcastController.pausePodcast();
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.play_circle_filled),
                        onPressed: () {
                          podcastController.resumePodcast();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
