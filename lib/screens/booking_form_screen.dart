import 'dart:convert';
import 'package:event_management_app/screens/plan.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class BookingFormScreen extends StatelessWidget {
  final Plan plan; // The Plan object passed from ReservationScreen
  final ename = TextEditingController();
  final edesc = TextEditingController();
  final edate = TextEditingController();
  final elocation = TextEditingController();
  final ecapacity = TextEditingController();

  BookingFormScreen({Key? key, required this.plan}) : super(key: key);

  Future<void> addevent() async {
    if(ename.text!=""||edate.text!=""||elocation.text!=""||ecapacity.text!=""||edesc.text!="")
    {
        try{
          String uri="http://10.0.12.162/event_api/add_event.php";
          var res=await http.post(Uri.parse(uri),body:{
            "ename":ename.text,
            "edate":edate.text,
            "elocation":elocation.text,
            "ecapacity":ecapacity.text,
            "edesc":edesc.text
          });

          var response=jsonDecode(res.body);
          if(response["success"]=="true")
          {
            print("Record Inserted");
            ename.text="";
            edate.text="";
            elocation.text="";
            ecapacity.text="";
            edesc.text="";

          }
          else{
            print("some issue");
          }
        }
        catch(e){
          print(e);
        }
    }
    else
    {
      print("please fill all fields");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Enter Event Details'),
        backgroundColor: const Color.fromARGB(255, 106, 132, 63),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                    TextFormField(
                    controller: ename,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter Event Name";
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: "Event Name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: edate,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter the date";
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: "Date",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: elocation,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter the location";
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: "Location",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: ecapacity,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter the capacity";
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: "Number of People",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: edesc,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Enter the description";
                      }
                      return null;
                    },
                    decoration: const InputDecoration(
                      labelText: "Description",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                   Container(
                    height: 60,
                    width: MediaQuery.of(context).size.width * 1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color.fromARGB(255, 106, 132, 63),
                    ),
                    child: TextButton(
                      onPressed:(){ 
                        addevent();
                      }, 
                      child: const Text(
                        "BOOK",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
      
          ],
        ),
      ),
    );
  }
}
