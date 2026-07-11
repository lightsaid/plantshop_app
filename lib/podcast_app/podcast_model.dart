class PodcastModel {
  final String audio;
  final String image;
  final String title;
  final String id;

  const PodcastModel({
    required this.audio,
    required this.image,
    required this.title,
    required this.id,
  });

  factory PodcastModel.fromJson(Map<String, dynamic> json) {
    return PodcastModel(
      audio: json['audio'],
      image: json['image'],
      title: json['title_original'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'audio': audio,
      'image': image,
      'title': title,
      'id': id,
    };
  }
}
