import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:weather_app/controller/network_caller.dart';
import 'package:weather_app/controller/network_response.dart';
import 'package:weather_app/controller/urls.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/view/widgets/temp_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  WeatherModel? weatherModel;
final String errorMessage="error";
  @override
  void initState() {
    super.initState();
   getWeather("Dhaka");
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.all(20),

        child: SingleChildScrollView(
          child: Stack(
            children: [
              Align(
                alignment: AlignmentGeometry.directional(1, -0.3),
                child: Container(
                  height: 300,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Align(
                alignment: AlignmentGeometry.directional(-1, -0.3),
                child: Container(
                  height: 300,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Align(
                alignment: AlignmentGeometry.directional(0, -1),
                child: Container(
                  height: 260,
                  width: 400,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    
                  ),
                ),
              ),
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 90.0, sigmaY: 90),

                child: Container(color: Colors.transparent),
              ),
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Aix on Provence",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    Text(
                      weatherModel?.location?.name ?? 'No location found',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Image.asset("asset/images/1.png"),
                    Center(
                      child: Text(
                        "21°C  ",
                        style: TextStyle(color: Colors.white, fontSize: 40),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Thunderstorm",
                        style: TextStyle(color: Colors.white, fontSize: 30),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Saturday 10 - 2:00 pm",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TempDetails(
                              image: 'asset/images/11.png',
                              text: 'Survise',
                              dateTime: '5:34pm',
                            ),

                            TempDetails(
                              image: 'asset/images/12.png',
                              text: 'Sunset',
                              dateTime: '7:30pm',
                            ),
                          ],
                        ),

                        SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TempDetails(
                              image: 'asset/images/13.png',
                              text: 'Tempo Max',
                              dateTime: '12°C ',
                            ),

                            TempDetails(
                              image: 'asset/images/14.png',
                              text: 'Tempo Min ',
                              dateTime: '4°C ',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

//  Future<WeatherModel?> getWeather(String country) async {
//   final NetworkResponse response = await NetworkCaller().getRequest(
//     "${Urls.baseUrl}&q=$country&aqi=no",
//   );

//   if (response.isSuccess) {
//     log(response.toString());
//     setState(() {
//       weatherModel = WeatherModel.fromJson( response.jsonResponse);
     
//     });
//   } else{
//     print("object");
//   }
//   return null;

// }

Future<WeatherModel?> getWeather(String country) async {
  final NetworkResponse response = await NetworkCaller().getRequest(
    "${Urls.baseUrl}&q=$country&aqi=no",
  );
  if (response.isSuccess) {
    log('Success: ${response.jsonResponse}');
    setState(() {
      weatherModel = WeatherModel.fromMap(response.jsonResponse);
    });
    return weatherModel;
  } else {
    print("Error: ${response.statusCode}");
    print("Response: ${response.jsonResponse}");
  }
  return null;
}

}

