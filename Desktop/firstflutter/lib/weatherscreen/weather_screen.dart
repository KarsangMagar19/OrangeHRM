import 'dart:convert';
import 'package:firstflutter/auth/user_provider.dart';
import 'package:firstflutter/user_details/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class WetherScreen extends StatefulWidget {
  const WetherScreen({super.key});

  @override
  State<WetherScreen> createState() => _WetherScreenState();
}

class _WetherScreenState extends State<WetherScreen> {
  late Future<Map<String, dynamic>> weather;

  @override
  void initState() {
    super.initState();
    weather = getCurrentData();
  }

  Future<Map<String, dynamic>> getCurrentData() async {
    try {
      String cityName = "Kathmandu";
      http.Response res = await http.get(Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$cityName&appid=59d6078c756a538151e5a58f67f214dc&units=metric"));

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        return data;
      } else {
        throw jsonDecode(res.body)['message'];
      }
    } catch (e) {
      throw e.toString();
    }
  }

  String formatTime(String timeStamp) {
    var originalTime = DateTime.parse(timeStamp);
    return DateFormat("h:mm a").format(originalTime);
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context, listen: false).user;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          user.firstName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                weather = getCurrentData();
              });
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder(
          future: weather,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text(snapshot.error.toString()),
              );
            } else if (!snapshot.hasData) {
              return const Center(
                child: Text("No data available"),
              );
            } else {
              final data = snapshot.data!;
              final currentTemp = data['list'][0]['main']['temp'];
              final currentcloud = data['list'][0]['weather'][0]['main'];

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            16,
                          ),
                        ),
                        elevation: 6,
                        // color: Colors.black38,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(children: [
                            Text(
                              "$currentTemp °C",
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            const Icon(
                              Icons.cloud,
                              size: 64,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              "$currentcloud",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ]),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Houlry Forcast",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 5,
                          itemBuilder: (context, index) {
                            return HourlyForecastItem(
                              icon: Icons.cloud,
                              time: formatTime(data['list'][index]['dt_txt']),
                              temp: data['list'][index + 1]['main']['temp']
                                  .toString(),
                            );
                          }),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Text(
                      "Additional Information",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        AdditonalInformationItem(
                          icon: Icons.water_drop,
                          numText:
                              data['list'][0]['main']['humidity'].toString(),
                          text: "Humidity",
                        ),
                        AdditonalInformationItem(
                          icon: Icons.wind_power,
                          numText: data['list'][0]['wind']['speed'].toString(),
                          text: "Wind Speed",
                        ),
                        AdditonalInformationItem(
                          icon: Icons.thermostat_auto,
                          numText:
                              data['list'][0]['main']['pressure'].toString(),
                          text: "Pressure",
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }
          }),
    );
  }
}

class AdditonalInformationItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final String numText;
  const AdditonalInformationItem(
      {super.key,
      required this.icon,
      required this.text,
      required this.numText});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Column(children: [
        Icon(
          icon,
          size: 32,
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          text,
          style: const TextStyle(
            fontSize: 16,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          numText,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ]),
    );
  }
}

//const String apiUrl = "https://api.openweathermap.org/data/2.5/weather?q=kathmandu&appid=d62729bb50acab508ba46efd81dfc735&units=metric";

class HourlyForecastItem extends StatelessWidget {
  final IconData icon;
  final String time;
  final String temp;
  const HourlyForecastItem(
      {super.key, required this.icon, required this.time, required this.temp});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: Column(children: [
          Text(
            time,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Icon(
            icon,
            size: 32,
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            temp,
          ),
        ]),
      ),
    );
  }
}
