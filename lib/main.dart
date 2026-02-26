import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(// eleccion de clores y esas cosas
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
          )
        ),
      home: SafeArea(
        child: Scaffold(// la estuctura de la app
        appBar: AppBar(
          title: Text(
            "Emma",
            style: TextStyle(
              color: Colors.blue, 
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          // leading: Icon(Icons.login),//esto generaba error con el Drawer
          actions: [
            Text("asda"),
            Icon(Icons.login)
          ],
          backgroundColor: Colors.blue,
        ),
        drawer: Drawer(
          backgroundColor: Colors.black,
          child: Column(
            children: [
              Text("Emma arriba"),
              Container(
                height: 100,
                width: 100,
                color: Colors.deepPurpleAccent,
              ),
              Text("Emma pero abajo de la cosa")
            ],
          ),
        ),
        bottomNavigationBar: 
        NavigationBar(destinations: [
          NavigationDestination(
            icon: Icon(Icons.home), 
            label: "Home"),
            NavigationDestination(
            icon: Icon(Icons.settings), 
            label: "Settings"),
        ],
        onDestinationSelected: (int value) {
          print(value);
        },
        selectedIndex: 1,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("Emma en el plus");
          },
          child: Icon(Icons.add),
        
        ),
        ),
      ),
    );
  }
}