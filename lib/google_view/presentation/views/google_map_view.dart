import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:my_maps_app/core/utilis/services/google_sevice/location_service.dart';
import 'package:my_maps_app/google_view/models/place_model.dart';

class GoogleMapView extends StatefulWidget {
  const GoogleMapView({super.key});

  @override
  State<GoogleMapView> createState() => _GoogleMapViewState();
}

class _GoogleMapViewState extends State<GoogleMapView> {
  late CameraPosition initialCameraPosition;
  late LocationService locationService;
  late GoogleMapController googleMapController;
   bool isFirstCall=true;
  @override
  void initState() {
    initialCameraPosition = CameraPosition(
      target: LatLng(0,0),
      zoom: 0,
    );
  //  initMarkers();
  //  initPolylines();
   locationService=LocationService();
   super.initState();
  }

  void dispose() {
    googleMapController.dispose();
    super.dispose();
  }

  Set<Marker> markers = {};
  Set<Polyline> polylines={};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: initialCameraPosition,
        cameraTargetBounds: CameraTargetBounds(
          LatLngBounds(
            southwest: LatLng(30.777695798246164, 34.49196149226882),
            northeast: LatLng(48.87532924048492, 53.75047096698056),
          ),
        ),
        onMapCreated: (controller) {
          googleMapController = controller; // intialize google map controller then call methods depends on it
         // initMapStyle();
        //  updateMyLocation();
            updateMyLocationRealTime();
        },
        markers: markers,
        zoomControlsEnabled: false,

      ),
    );
  }

  Future<void> initMapStyle() async {
    var nightMapStyle = await DefaultAssetBundle.of(
      context,
    ).loadString('assets/map_style/night.json');
    googleMapController!.setMapStyle(nightMapStyle);
  }

  Future<void> initMarkers() async {
    BitmapDescriptor markerIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(),
      'assets/images/img.png',
    ); // create marker icon
    var placesMarkers =
        places
            .map(
              (e) => Marker(
                markerId: MarkerId(e.id),
                position: e.latLng,
                infoWindow: InfoWindow(title: e.name),
                icon: markerIcon,
              ),
            )
            .toSet(); //conver place to marker

    markers.addAll(placesMarkers);
    setState(() {}); // to show marker icon
  }

  void initPolylines(){
    Polyline polyline=Polyline(polylineId:PolylineId('1'),
    startCap: Cap.roundCap,
    width: 3,
    zIndex: 1,
    geodesic: true,
    patterns: [PatternItem.dot],
    color: Colors.orangeAccent,
    points: [LatLng(34.83601980309365, 36.22435100857814),
    LatLng(35.61283853083007, 36.26370068507832),
    LatLng(35.99049124243039, 36.89329550908112)]);
    polylines.add(polyline);
  }



  Future<void> updateMyLocationRealTime() async {
      try {
      await locationService.getRealTimeLocationData((locationData){
          updateMyCameraRealTime(locationData);
          setMyLocationMarker(locationData);
          setState(() {

          });
        });
      } on LocationServiceException catch (e) {
        // TODO
      }on LocationPermissionException catch (e) {
        // TODO
      }catch (e) {
        // TODO
      }
  }

  Future<void> updateMyLocation() async {
    try {
      var locationData=await locationService.getLocationData();
      CameraPosition cameraPosition=CameraPosition(target:LatLng(locationData.latitude!,locationData.longitude!),
          zoom: 20);
      googleMapController.animateCamera(
          CameraUpdate.newCameraPosition(cameraPosition));
     setMyLocationMarker(locationData);
      setState(() {

      });

    } on LocationServiceException catch (e) {
      // TODO
    }on LocationPermissionException catch (e) {
      // TODO
    }catch(e){
      // TODO
    }
  }

  void updateMyCameraRealTime(LocationData locationData) {
    if(isFirstCall){ //when get location for the first time zoom change to 17
      CameraPosition cameraPosition=CameraPosition(target:LatLng(locationData.latitude!,locationData.longitude!),
      zoom: 15);
      googleMapController.animateCamera(
          CameraUpdate.newCameraPosition(cameraPosition));
      isFirstCall=false;
    }else{ //only update latlng when user zoom in or out zoom not changed to 17
      googleMapController.animateCamera(
          CameraUpdate.newLatLng(LatLng(locationData.latitude!,locationData.longitude!),));//no need to change zoom level no need to update camera position
    }

  }

  void setMyLocationMarker(LocationData locationData) {
     var myLocationMarker=Marker(markerId: MarkerId('my  marker'),
        position: LatLng(locationData.latitude!,locationData.longitude!));

    markers.add(myLocationMarker);
  }
}
