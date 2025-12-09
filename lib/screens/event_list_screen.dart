import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  List eventdata=[];
  Future<void> getrecord() async{

    

    String uri="http://10.0.12.162/event_api/view_event.php";
    try{
          var response=await http.get(Uri.parse(uri));

          setState(() {
            eventdata=jsonDecode(response.body);
          });
          
        }
        catch(e){
          print(e);
        }
  }

   @override
  void initState() {
    getrecord();
    super.initState();
  }

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Events',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),
        foregroundColor: const Color.fromARGB(255, 227, 224, 224),
        backgroundColor: const Color.fromARGB(255, 106, 132, 63),
      ),
      /*body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Events',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),*/
      body:ListView.builder(
        itemCount: eventdata.length,
        itemBuilder: (context,index)
        {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(eventdata[index]["ename"]),
              subtitle: Text(eventdata[index]["elocation"]),
              trailing: Text(eventdata[index]["edate"]),
            ),
          );
        }
      
      ),
    );
  }
}

