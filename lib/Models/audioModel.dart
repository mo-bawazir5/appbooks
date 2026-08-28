class BookAudioModel {
  String id;
  String title;
  String description;
  String audioUrl;
  String coverUrl;
  int length;

  BookAudioModel({
    required this.id,
    required this.title,
    required this.description,
    required this.audioUrl,
    required this.coverUrl,
    required this.length,
  });

  factory BookAudioModel.fromJson(Map<String, dynamic> json) {
    return BookAudioModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      audioUrl: json['audioUrl'] ?? '',
      coverUrl: json['coverUrl'] ?? '',
      length: json['length'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'audioUrl': audioUrl,
      'coverUrl': coverUrl,
      'length': length,
    };
  }
}
