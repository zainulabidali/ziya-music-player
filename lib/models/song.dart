class Song {
  final String id;
  final String title;
  final String artist;
  final String url; // Local/Network
  final Duration duration;
  bool isFavorite;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.url,
    required this.duration,
    this.isFavorite = false,
  });
}
