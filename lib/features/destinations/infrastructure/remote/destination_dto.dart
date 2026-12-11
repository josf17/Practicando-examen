import '../../domain/destination.dart';

// Provisional contract: confirm these keys against the backend documentation
// when the instructor provides it. There is no supplied API contract yet.
class DestinationDto {
  final Map<String, dynamic> data;
  const DestinationDto(this.data);
  factory DestinationDto.fromJson(Map<String, dynamic> json) => DestinationDto(json);
  String _requiredText(String key) {
    final value = data[key];
    if (value is! String && value is! num) {
      throw FormatException('Missing or invalid destination field: $key');
    }
    return value.toString();
  }
  Destination toDestination() => Destination(
    id: _requiredText('id'),
    image: data['image'] as String,
    title: data['title'] as String,
    country: data['country'] as String,
    city: data['city'] as String,
    type: data['type'] as String,
    bestSeason: data['bestSeason'] as String,
    duration: _requiredText('duration'),
    price: _requiredText('price'),
    rating: (data['rating'] as num).toDouble(),
    synopsis: data['synopsis'] as String,
    highlights: (data['highlights'] as List).cast<String>(),
  );
}
