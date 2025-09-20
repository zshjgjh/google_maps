import 'package:google_maps_flutter/google_maps_flutter.dart';

class PlaceModel{
  final String id;
  final LatLng latLng;
  final String name;

  PlaceModel({required this.id, required this.latLng, required this.name});
}

List<PlaceModel> places=[
  PlaceModel(id: '1', latLng: LatLng(35.061895785434636, 36.406250266969664), name: 'masyaf'),
PlaceModel(id: '2', latLng: LatLng(34.874960447505835, 36.05761691703278), name: 'derekish'),
PlaceModel(id: '3', latLng: LatLng(34.818443368113044, 36.16306774510011), name: 'safita')];