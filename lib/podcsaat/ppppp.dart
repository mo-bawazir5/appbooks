import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:app_bocks/podcsaat/detalils-podcsat.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: Text('Favorites')),
      body: user == null
          ? Center(child: Text('Please log in to see your favorites.'))
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('favorites')
                  .doc(user.uid)
                  .collection('podcasts')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
                final podcasts = snapshot.data!.docs
                    .map((doc) => PodcastModel.fromJson(doc.data() as Map<String, dynamic>, doc.id))
                    .toList();

                if (podcasts.isEmpty) {
                  return Center(child: Text('No favorite podcasts found.'));
                }

                // عرض البودكاستات في GridView
                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // عدد الأعمدة في GridView
                    crossAxisSpacing: 10, // المسافة بين الأعمدة
                    mainAxisSpacing: 10, // المسافة بين الصفوف
                    childAspectRatio: 0.75, // النسبة بين العرض والارتفاع لكل عنصر
                  ),
                  itemCount: podcasts.length,
                  itemBuilder: (context, index) {
                    final podcast = podcasts[index];
                    return GestureDetector(
                      onTap: () {
                        // الانتقال إلى صفحة تفاصيل البودكاست عند النقر
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PodcastDetailsPage(podcast: podcast),
                          ),
                        );
                      },
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 6,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // صورة الغلاف للبودكاست
                                ClipRRect(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                                  child: Image.network(
                                    podcast.coverUrl,
                                    height: 150,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // عنوان البودكاست
                                      Text(
                                        podcast.title,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 5),
                                      // وصف البودكاست
                                      Text(
                                        podcast.description,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[700],
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // زر الحذف
                          Positioned(
                            top: 5,
                            right: 5,
                            child: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deletePodcast(context, podcast),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
    );
  }

  // دالة لحذف البودكاست من المفضلة
  void _deletePodcast(BuildContext context, PodcastModel podcast) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    bool? confirmDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Podcast'),
        content: Text('Are you sure you want to remove this podcast from your favorites?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmDelete == true) {
      try {
        await FirebaseFirestore.instance
            .collection('favorites')
            .doc(user.uid)
            .collection('podcasts')
            .doc(podcast.id)
            .delete();

        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Podcast removed from favorites.'),
        ));
      } catch (e) {
        print('Error deleting podcast: $e');
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Failed to remove podcast.'),
        ));
      }
    }
  }
}
