import 'package:flutter/material.dart';
import 'package:flutter_practicals/login.dart';
import 'package:flutter_practicals/scrollviewimage.dart';

class TabExample extends StatefulWidget {
  const TabExample({super.key});

  @override
  State<TabExample> createState() => _TabExampleState();
}

class _TabExampleState extends State<TabExample> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            bottom: TabBar(
                tabs: [
                  Tab(icon: Icon(Icons.home),text: 'Home',),
                  Tab(icon: Icon(Icons.settings),text: 'Setting',),
                  Tab(icon: Icon(Icons.message),text: 'Message',),
                ]
            ),
          ),
          body: TabBarView(
              children:[
                Center(child: LoginScreen()),
                Center(child: ScrollImge()),
                Center(child: Text('Messages')),
              ]
          ),
        )
    );
  }
}
