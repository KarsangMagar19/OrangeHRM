import 'package:flutter/material.dart';

class TabBarScreen extends StatefulWidget {
  const TabBarScreen({super.key});

  @override
  State<TabBarScreen> createState() => _TabBarScreenState();
}

class _TabBarScreenState extends State<TabBarScreen>
with TickerProviderStateMixin{
  late TabController tabController;
  @override
  void initState(){
    super.initState();
    tabController=TabController(length: 2, vsync: this);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text(
          "Tab Bar Screen"
        ),
      ),
      body: Column(
        children: [
          TabBar(
            controller: tabController,
              tabs:const [
            Tab(
              text: "Overview",
            ),
            Tab(
              text: "Detail",
            ),
          ],
          ),
           SizedBox(
            height: 300,
            child: TabBarView(controller:tabController,
              children: const [
              Card(
                color: Colors.black,
              ),
              Card(
                color: Colors.green,
              ),
            ],),
          )
        ],),
    );
  }
}
