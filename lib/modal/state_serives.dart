import 'dart:convert';
import 'package:covid_19/modal/app_url.dart';
import 'package:covid_19/modal/world_state_data.dart';
import 'package:http/http.dart' as http;


class StateSerives {

  
 static Future<WorldStateData> fetchWorldState() async {
    
    try{
      
      final response = await http.get(Uri.parse(AppUrl.worldStateApi));

    if(response.statusCode == 200){

      var data = jsonDecode(response.body);

      return WorldStateData.fromJson(data);

    }else{
      throw Exception("Error ${response.statusCode}");
    }
      
    }catch(e){
      throw Exception("Something wrong in Api $e");
    }
    
    
  }




  static Future<List<dynamic>> countriesApi() async{
    
    try{
      
      final response = await http.get(Uri.parse(AppUrl.countriesApi));

      if(response.statusCode == 200){
        var data = jsonDecode(response.body);
        return data;

      }else{
        throw Exception("Error ${response.statusCode}");
      }
      
      
      
    }catch(e){
      
      throw Exception("Something Error $e ");
      
    }
    
    
    
  }
  
}



