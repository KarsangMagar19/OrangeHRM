import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import '../buttombar/buttombar.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late double longitude;
  late double latitude;
  bool isLoading = false;
  void initState() {
    super.initState();
    checkLocationPermission();
  }

  Future<void> checkLocationPermission() async {
    final PermissionStatus status = await Permission.location.status;
    if (status.isGranted) {
      getLongitudeAndLatitude();
    } else {
      openAppSettings();
      Navigator.pushNamedAndRemoveUntil(
          context, BottomBar.routeName, (route) => false);
      setState(() {});
    }
  }

  Future<Position> getPosition() async {
    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    return position;
  }

  Future<void> getLongitudeAndLatitude() async {
    setState(() {
      isLoading = true;
    });
    final position = await getPosition();
    longitude = position.longitude;
    latitude = position.latitude;
    List<Placemark> placeMark =
        await placemarkFromCoordinates(latitude, longitude);
    print("The street name is ${placeMark[0].country}");
    print("The street name is ${placeMark[0].street}");
    print("The street name is ${placeMark[0].subAdministrativeArea}");
    print("The street name is ${placeMark[0].administrativeArea}");
    print("The street name is ${placeMark[0].locality}");
    print("The sublocality name is ${placeMark[0].subLocality}");
    print("The street name is ${placeMark[0].postalCode}");
    print("The street name is ${placeMark[0].name}");
    print("The street name is ${placeMark[0].isoCountryCode}");
    //getCurrentData(placeMark[0].subAdministrativeArea!);
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Location Screen"),
        ),
        body: isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("The value of latitude is $latitude"),
                    Text("The value of longitude is $longitude")
                  ],
                ),
              ));
  }
}
