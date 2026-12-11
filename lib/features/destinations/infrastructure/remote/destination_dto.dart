import '../../domain/destination.dart';

class DestinationDto {
  final int id;
  final String posterPath;
  final String title;
  final String country;
  final String city;
  final String type;
  final String bestSeason;
  final int durationDays;
  final double priceUSD;
  final double rating;
  final String overview;
  final List<String> highlights;

  const DestinationDto({
    required this.id,
    required this.posterPath,
    required this.title,
    required this.country,
    required this.city,
    required this.type,
    required this.bestSeason,
    required this.durationDays,
    required this.priceUSD,
    required this.rating,
    required this.overview,
    required this.highlights,
  });

  factory DestinationDto.fromJson(Map<String, dynamic> json) => DestinationDto(
    id: (json['id'] as num).toInt(),
    posterPath: json['posterPath'] as String,
    title: json['title'] as String,
    country: json['country'] as String,
    city: json['city'] as String,
    type: json['type'] as String,
    bestSeason: json['bestSeason'] as String,
    durationDays: (json['durationDays'] as num).toInt(),
    priceUSD: (json['priceUSD'] as num).toDouble(),
    rating: (json['rating'] as num).toDouble(),
    overview: json['overview'] as String,
    highlights: (json['highlights'] as List).cast<String>(),
  );

  Destination toDestination() => Destination(
    id: id.toString(),
    image: posterPath,
    title: title,
    country: country,
    city: city,
    type: type,
    bestSeason: bestSeason,
    duration: '$durationDays ${durationDays == 1 ? 'día' : 'días'}',
    price: '${priceUSD.toStringAsFixed(2)} USD',
    rating: rating,
    synopsis: overview,
    highlights: highlights,
  );
}
