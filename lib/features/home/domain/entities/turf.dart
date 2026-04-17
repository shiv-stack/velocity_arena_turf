import 'package:equatable/equatable.dart';

class Turf extends Equatable {
  final String id;
  final String name;
  final String type; // e.g., 'SOCCER', 'CRICKET'
  final String description;
  final String imageUrl;
  final double rating;
  final String pricePerHour;
  final String distance;
  final String status; // e.g., 'AVAILABLE NOW', 'FILLING FAST', 'OPENS AT 4PM'
  final String location;

  const Turf({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.pricePerHour,
    required this.distance,
    required this.status,
    required this.location,
  });

  @override
  List<Object?> get props => [id, name, type, status];
}
