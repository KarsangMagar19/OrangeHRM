import 'package:flutter/material.dart';

class Demo extends StatelessWidget {
  const Demo({super.key});

  @override
  Widget build(BuildContext context) {
    String img =
        "https://i0.wp.com/ghumante.com/wp-content/uploads/2021/03/72879400_3594431213904214_4152555221370798080_o.jpg?resize=1140%2C760&ssl=1";
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 24,
        ),
        title: const Text("Demo page"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(img),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        "Oschinen Lake Campground",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                      Text(
                        "Oschinen Lake Campground",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w200,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 80,
                  ),
                  Icon(
                    Icons.star_rate,
                    color: Colors.amber,
                  ),
                  Text(
                    "4.0",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    splashColor: Colors.black,
                    onTap: () {},
                    child: Icon(
                      Icons.call,
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  InkWell(
                      splashColor: Colors.black,
                      onTap: () {},
                      child: Icon(Icons.send)),
                  SizedBox(
                    width: 10,
                  ),
                  InkWell(
                      splashColor: Colors.black,
                      onTap: () {},
                      child: Icon(Icons.share)),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Call",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  SizedBox(
                    width: 100,
                  ),
                  Text(
                    "Route",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Text(
                    "Share",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Oeschinen Lake (German: Oeschinensee) is a lake in the Bernese Oberland, Switzerland, "
                "4 kilometres (2.5 mi) east of Kandersteg in the Oeschinen valley."
                "At an elevation of 1,578 metres (5,177 ft), it has a surface area of 1.1147 square kilometres (0.4304 sq mi)."
                "Its maximum depth is 56 metres (184 ft).The lake was created by a giant landslide and is fed through a series of "
                " mountain creeks and drains underground. The water then resurfaces as the Oeschibach. "
                "Part of it is captured for electricity production and as water supply for Kandersteg.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
