import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'MyApp'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState(){
    super.initState();

    apicall();
  }

  dynamic mydata = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: mydata.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white,
            child: ListTile(
              title: Text(mydata[index]['title'].toString()),
              subtitle: Text(mydata[index]['price'].toString()),
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  mydata[index]['image'].toString(),
                ),
              ),
              trailing: Icon(Icons.favorite, color:  Colors.red),
            ),
          );
        },
      ),
    );
  }

  void apicall() async {
    var url = Uri.https('fakestoreapi.com','products');
    var response = await http.get(url);
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    var jsondata = jsonDecode(response.body);
    setState(() {
      mydata = jsondata;
    });
  }
}