import 'package:location/location.dart';

class LocationService{
  Location location=Location();

  Future<void> checkAndRequestLocationService() async {
    var isServiceEnabled= await location.serviceEnabled();
    if(isServiceEnabled ==false){
      await location.requestService();
      if(isServiceEnabled==false){
       throw LocationServiceException();
      }
    }
  }

  Future<void> checkAndRequestLocationPermission() async {
    var permissionStatus=await location.hasPermission();
    if(permissionStatus==PermissionStatus.deniedForever){
      throw LocationPermissionException();
    }
    if(permissionStatus==PermissionStatus.denied) { // if denied for ever no need to request permission
      permissionStatus= await location.requestPermission();
      if (permissionStatus != PermissionStatus.granted) {
        throw LocationPermissionException();
      }
    }


  }

  Future<void> getRealTimeLocationData(void Function(LocationData)? onData) async {
    await checkAndRequestLocationService();
    await checkAndRequestLocationPermission();
    location.onLocationChanged.listen(onData);
    location.changeSettings(distanceFilter: 5); //every 5meter location updated stream sevice
  }
  Future<LocationData> getLocationData() async { //not in real time
    await checkAndRequestLocationService();
    await checkAndRequestLocationPermission();
    return await location.getLocation();
  }

}

class LocationServiceException implements Exception{}

class LocationPermissionException implements Exception{}