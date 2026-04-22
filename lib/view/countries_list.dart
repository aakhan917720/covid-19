
import 'package:covid_19/modal/state_serives.dart';
import 'package:covid_19/view/world_record.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';


class CountriesList extends StatefulWidget {
  const CountriesList({super.key});

  @override
  State<CountriesList> createState() => _CountriesListState();
}

class _CountriesListState extends State<CountriesList>{
  final TextEditingController searchController = TextEditingController();
  late Future<List<dynamic>> _countriesApi;
  final StateSerives _stateSerives = StateSerives();



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _countriesApi = StateSerives.countriesApi();
  }



  @override
  void dispose() {
    // TODO: implement dispose
    searchController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        elevation: 2,
        backgroundColor: Colors.black54,


      ),
      body: SafeArea(
        child: Column(
          children: [


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  hintText: "Search country name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
            ),


            Expanded(
              child: FutureBuilder(
                  future: _countriesApi,
              
                  builder: (context, AsyncSnapshot<List<dynamic>> snapshot){
              
                    if(!snapshot.hasData){
                      // SHIMMER EFFECT
                     return ListView.builder(
                          itemCount: 3,
              
                          itemBuilder: (context, index){

                            return Shimmer.fromColors(

                              baseColor: Colors.grey.shade700,
                              highlightColor: Colors.grey.shade200,

                              child: Column(


                                children: [

                                  ListTile(
                                    title: Container(height: 10,width: 89, color: Colors.white),
                                    subtitle: Container(height: 10, width: 98, color: Colors.white,),
                                    leading: Container(height: 50, width: 50, color: Colors.white,),
                                  )



                                ],

                              ),

                            );
              
                          }
              
              
              
                      );
                    }else {
              
              
                      return ListView.builder(

                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index){

                          final item = snapshot.data![index];
                          final String name = item["country"];

                          if(searchController.text.isEmpty || name.toLowerCase().contains(searchController.text.toLowerCase()))
                          {

                           return Column(
                              children: [


                                GestureDetector(
                                  onTap: (){
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context)=>WorldRecord(




                                            image: snapshot.data![index]["countryInfo"]["flag"],
                                            name: snapshot.data![index]["country"],
                                            totalCases: snapshot.data![index]["cases"] ?? 0,
                                            totalRecovered: snapshot.data![index]["recovered"] ?? 0,
                                            totalDeaths: snapshot.data![index]["deaths"] ?? 0,
                                            active: snapshot.data![index]["active"] ?? 0 ?? 0,
                                            test: snapshot.data![index]["tests"] ?? 0,
                                            critical: snapshot.data![index]["critical"] ?? 0,


                                          ),


                                        )
                                    );
                                  },

                                  child: ListTile(

                                    title: Text(snapshot.data![index]["country"]),
                                    subtitle: Text(snapshot.data![index]["cases"].toString()),

                                    leading: Image(
                                      height: 50,
                                      width: 50,

                                      image: NetworkImage(
                                        snapshot.data![index]["countryInfo"]["flag"],
                                      ),

                                    ),




                                  ),
                                ),


                              ],
                            );



                          }else if(name.toLowerCase().contains(searchController.text.toLowerCase())){
                            return Column(
                              children: [


                                GestureDetector(
                                  onTap: (){
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context)=>WorldRecord(




                                            image: snapshot.data![index]["countryInfo"]["flag"],
                                            name: snapshot.data![index]["country"],
                                            totalCases: snapshot.data![index]["cases"] ?? 0,
                                            totalRecovered: snapshot.data![index]["recovered"] ?? 0,
                                            totalDeaths: snapshot.data![index]["deaths"] ?? 0,
                                            active: snapshot.data![index]["active"] ?? 0 ?? 0,
                                            test: snapshot.data![index]["tests"] ?? 0,
                                            critical: snapshot.data![index]["critical"] ?? 0,


                                          ),


                                        )
                                    );
                                  },

                                  child: ListTile(

                                    title: Text(snapshot.data![index]["country"]),
                                    subtitle: Text(snapshot.data![index]["cases"].toString()),

                                    leading: Image(
                                      height: 50,
                                      width: 50,

                                      image: NetworkImage(
                                          snapshot.data![index]["countryInfo"]["flag"],
                                      ),

                                    ),




                                  ),

                                ),


                              ],
                            );

                          }else{
                            return SizedBox.shrink();
                          }

                        },


                      );
              
              
              
                    }
              
                  }
              
              
              ),
            ),










              // ON TAP FOR THE DETAIL SCREEN


              // GestureDetector(
              //   onTap: (){
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context)=>WorldRecord(
              //
              //
              //
              //
              //           image: snapshot.data![index]["countryInfo"]["flag"],
              //           name: snapshot.data![index]["country"],
              //           totalCases: snapshot.data![index]["cases"] ?? 0,
              //           totalRecovered: snapshot.data![index]["recovered"] ?? 0,
              //           totalDeaths: snapshot.data![index]["deaths"] ?? 0,
              //           active: snapshot.data![index]["active"] ?? 0 ?? 0,
              //           test: snapshot.data![index]["test"] ?? 0,
              //           critical: snapshot.data![index]["critical"] ?? 0,
              //
              //
              //         ),
              //
              //
              //       )
              //     );
              //   },
              //
              //   child: ListTile(
              //
              //     leading: Image(
              //       height: 50,
              //       width: 50,
              //
              //       image: AssetImage("images/virus.png"),
              //
              //     ),
              //
              //     title: Text("country"),
              //     subtitle: Text("Cases"),
              //
              //
              //               ),
              // ),













          ],
        ),
      ),
    );
  }
}
