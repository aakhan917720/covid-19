import 'package:covid_19/view/world_state.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class WorldRecord extends StatefulWidget {

  String image;
  String name;
  int totalCases, totalDeaths, totalRecovered, active, critical, test;
    WorldRecord({super.key,

     required this.image,
     required this.name,
     required this.totalCases,
     required this.totalDeaths,
     required this.totalRecovered,
     required this.active,
     required this.critical,
     required this.test,

   });

  @override
  State<WorldRecord> createState() => _WorldRecordState();
}

class _WorldRecordState extends State<WorldRecord> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
      body: SafeArea(


        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [

            Stack(
              alignment: Alignment.topCenter,

              children: [

              Padding(
                padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * .067),

                child: Column(
                
                  children: [


                    SizedBox(height: MediaQuery.of(context).size.height * 0.006,),

                    ReuseableRow(title: "Cases", value: widget.totalCases.toString()),
                    ReuseableRow(title: "Total Recovered", value: widget.totalRecovered.toString()),
                    ReuseableRow(title: "Critical", value: widget.critical.toString()),
                    ReuseableRow(title: "Active", value: widget.active.toString()),
                    ReuseableRow(title: "Test", value: widget.test.toString()),
                    ReuseableRow(title: "Total Deaths", value: widget.totalDeaths.toString()),


                  ],
                
                ),
              ),


                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(widget.image),
                )

              ],
            ),





          ],

        ),
      ),
    );
  }
}
