class Destination {
  final String id;
  final String image;
  final String title;
  final String country;
  final String city;
  final String type;
  final String bestSeason;
  final String duration;
  final String price;
  final double rating;
  final String synopsis;
  final List<String> highlights;

  Destination({required this.id, required this.image, required this.title,
    required this.country, required this.city, required this.type,
    required this.bestSeason, required this.duration, required this.price,
    required this.rating, required this.synopsis, required List<String> highlights})
      : highlights = List.unmodifiable(highlights);
}
