import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  _LocationScreenState createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  String _locationMessage = "Press button to get location";

  Future<void> getCurrentLocation()async{

    LocationPermission permission= await Geolocator.checkPermission();
    if(permission==LocationPermission.denied){
      LocationPermission permission =await Geolocator.requestPermission();
      if(permission==LocationPermission.denied){
        setState(() {
          _locationMessage="Location permission denied";
          print("${_locationMessage}");

        });
        return;
      }
    }
    try{
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.best
      );
      setState(() {
        print("Latitude:${position.latitude}");
        print("longitude:${position.longitude}");
        print("Accuracy:${position.accuracy.toStringAsFixed(2)}meters");

        _locationMessage=""
            "\nLatitude:${position.latitude}"
            "\nLongitude:${position.longitude}"
            "\nAccuracy:${position.accuracy.toStringAsFixed(2)}meters";
      });
    } catch (e) {
      setState(() {
        _locationMessage = "Error: $e";
      });
    }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigoAccent,
      appBar: AppBar(title: Text("Get Latitude & Longitude")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _locationMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20,color: Colors.white),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: (){
                getCurrentLocation();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
                Text("your command is successfully"),backgroundColor:
                Colors.indigo,),);
              },
              child: Text("Get My Location"),
            ),
          ],
        ),
      ),
    );
  }
}
