import 'package:latlong2/latlong.dart';

class NongkrongSpot {
  final String id;
  final String name;
  final String area;
  final String category;
  final String address;
  final String openHours;
  final String priceRange;
  final double rating;
  final String description;
  final List<String> highlights;
  final LatLng location;

  const NongkrongSpot({
    required this.id,
    required this.name,
    required this.area,
    required this.category,
    required this.address,
    required this.openHours,
    required this.priceRange,
    required this.rating,
    required this.description,
    required this.highlights,
    required this.location,
  });
}