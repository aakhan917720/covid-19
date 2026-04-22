import 'package:covid_19/modal/state_serives.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';

import '../modal/world_state_data.dart';
import 'countries_list.dart';



class WorldState extends StatefulWidget {
  const WorldState({super.key});

  @override
  State<WorldState> createState() => _WorldStateState();
}

class _WorldStateState extends State<WorldState> with TickerProviderStateMixin{

  late final AnimationController _controller = AnimationController(
    duration: Duration(seconds: 3),
    vsync: this)..repeat();


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }












  final colorList = <Color>[
    Color(0xff4285F4),
    Color(0xff1aa260),
    Color(0xffde5246),


  ];


  late Future<WorldStateData> _worldStateFuture;

  @override
  void initState() {
    super.initState();
    _worldStateFuture = StateSerives.fetchWorldState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        
        
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
        
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
        
              children: [
        
        
                // HEIGHT OF THE TOP
        
                SizedBox(height: MediaQuery.of(context).size.height * .001),



                FutureBuilder(

                  future: _worldStateFuture,
                  builder: (context, AsyncSnapshot<WorldStateData> snapshot){











                    /////////////////////



                    if(!snapshot.hasData){

                      return SizedBox(
                        height: 40,

                        child: SpinKitFadingCircle(

                          color: Colors.white,
                          size: 50,
                          controller: _controller,

                        ),

                      );


                    }else{



                      /////////////



                      return Column(

                        children: [

                          ///////////////





                          PieChart(
                            dataMap: {

                              "Total" : double.parse(snapshot.data!.cases.toString()),
                              "Recovered" : double.parse(snapshot.data!.recovered.toString()),
                              "Deaths" : double.parse(snapshot.data!.deaths.toString()),

                            },
                            chartType: ChartType.ring,
                            colorList: colorList,
                            animationDuration: Duration(
                              milliseconds: 1200,
                            ),
                            chartValuesOptions: ChartValuesOptions(
                                showChartValuesInPercentage: true
                            ),
                            chartRadius: MediaQuery.of(context).size.width / 3.2,
                            legendOptions: LegendOptions(
                              legendPosition: LegendPosition.left,
                            ),

                          ),

                          // Text("The sdus", selectionColor: Colors.blue,),






                          Padding(
                            padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * .03),
                            child: Card(
                              child: Column(


                                children: [

                                  ReuseableRow(title: "Total", value: snapshot.data!.cases.toString()),
                                  ReuseableRow(title: "Deaths", value: snapshot.data!.deaths.toString()),
                                  ReuseableRow(title: "Recovered", value: snapshot.data!.recovered.toString()),
                                  ReuseableRow(title: "Active", value: snapshot.data!.active.toString()),
                                  ReuseableRow(title: "Critical", value: snapshot.data!.critical.toString()),
                                  ReuseableRow(title: "Today Cases", value: snapshot.data!.todayCases.toString()),
                                  ReuseableRow(title: " Today Recovered", value: snapshot.data!.todayRecovered.toString()),
                                  ReuseableRow(title: " Today Deaths", value: snapshot.data!.todayDeaths.toString()),

                                ],

                              ),
                            ),
                          ),


                          // TRACK COUNTRIES BUTTON

                          InkWell(
                            onTap: (){
                              Navigator.push(context,
                                  MaterialPageRoute(
                                    builder: (context)=>CountriesList(),
                                  )
                              );
                            },

                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color(0xff1aa260),
                              ),
                              child: Center(
                                child: Text("Track Countries",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                          ),


                          /////////////////////

                        ],


                      );





                    }



                  },



                ),






                //         // PIE CHART SHOW OF THE COUNTRIES INFORMATION


                // PieChart(
                //   dataMap: {
                //     "Cases" : 100,
                //     "TotalRecovered": 70,
                //     "Deaths": 10,
                //   },
                //   chartType: ChartType.ring,
                //   colorList: colorList,
                //   animationDuration: Duration(
                //     milliseconds: 1200,
                //   ),
                //   chartValuesOptions: ChartValuesOptions(
                //       showChartValuesInPercentage: true
                //   ),
                //   chartRadius: MediaQuery.of(context).size.width / 3.2,
                //   legendOptions: LegendOptions(
                //     legendPosition: LegendPosition.left,
                //   ),
                //
                // ),
                //
                // // Text("The sdus", selectionColor: Colors.blue,),
                //
                //
                //

                //
                //
                // Container(
                //   child: Padding(
                //     padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * .03),
                //     child: Card(
                //       child: Column(
                //
                //
                //         children: [
                //
                //           ReuseableRow(title: "Total", value: snapshot.data!.cases.toString()),
                //           ReuseableRow(title: "Deaths", value: snapshot.data!.deaths.toString()),
                //           ReuseableRow(title: "Recovered", value: snapshot.data!.recovered.toString()),
                //           ReuseableRow(title: "Active", value: snapshot.data!.active.toString()),
                //           ReuseableRow(title: "Critical", value: snapshot.data!.critical.toString()),
                //           ReuseableRow(title: "Today Cases", value: snapshot.data!.todayCases.toString()),
                //           ReuseableRow(title: " Today Recovered", value: snapshot.data!.todayRecovered.toString()),
                //           ReuseableRow(title: " Today Deaths", value: snapshot.data!.todayDeaths.toString()),
                //
                //         ],
                //
                //       ),
                //     ),
                //   ),
                // ),


                // TRACK COUNTRIES BUTTON

                // InkWell(
                //   onTap: (){
                //     Navigator.push(context,
                //         MaterialPageRoute(
                //             builder: (context)=>CountriesList(),
                //         )
                //     );
                //   },
                //
                //   child: Container(
                //       height: 50,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(12),
                //         color: Color(0xff1aa260),
                //       ),
                //       child: Center(
                //         child: Text("Track Countries",
                //           style: TextStyle(
                //             color: Colors.white,
                //             fontSize: 20,
                //             fontWeight: FontWeight.bold,
                //           ),
                //         ),
                //       ),
                //     ),
                //
                // ),
                //
        
        
        // ),  /// FUTURE BUILDER BRACKET
        
              ],
        
        
            ),
          ),
      ),

    );
  }
}



class ReuseableRow extends StatelessWidget {
  String title, value;
  ReuseableRow({super.key, required this.title,  required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(left: 12, right: 12, top: 10, bottom: 5),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Text(title),
                Text(value),

              ],
            ),
            SizedBox(height: 10,),
            Divider(color: Colors.black54,),


          ],
        ),
      );
  }
}








































