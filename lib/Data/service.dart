import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:post_fetch_data/Data/model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Service {

  final String supabaseUrl = dotenv.env['SUPABASE_URL']!;
  final String publishableKey = dotenv.env['SUPABASE_KEY']!;

  Future<void> postData(String title , String body , int userId) async{
    final url = Uri.parse("$supabaseUrl/rest/v1/posts");
    final response = await http.post(
      url,
      headers: {
        'apikey' : publishableKey,
        'content-type' : 'application/json',
        'Prefer' : 'return=representation',
      } ,
      body: jsonEncode({
        "title" : title,
        "body" : body,
        "user_id" : userId,
      }),
    );
    if(response.statusCode == 200 || response.statusCode == 201){
      print('Post Created Successfully');
    } else {
      print("Post Not Created ${response.statusCode}");
    }
  }

  Future<List<Model>> getData() async{
    final url = Uri.parse("$supabaseUrl/rest/v1/posts?select=*");
    final response = await http.get(
      url,
      headers: {
        'apikey' : publishableKey,
      }
    );
    if(response.statusCode == 200){
      final data = jsonDecode(response.body) as List;
      List<Model> post = [];

      for(int i=0; i<data.length;i++){
        post.add(Model.fromJson(data[i]));
      }

      return post;
    } else {
      throw Exception("Failed to Get Data");
    }
  }


  Future<void> deletedData(int id) async {
    final url = Uri.parse("$supabaseUrl/rest/v1/posts?id=eq.$id");
    final response = await http.delete(
      url,
      headers: {
        'apikey' : publishableKey,
        'Prefer': 'return=representation',
      }
    );

    if(response.statusCode == 200 || response.statusCode == 204){
      print("Deleted SuccessFully");
    } else {
      print("Not Deleted");
    }

  }

  Future<void> updateData(int id , String title) async{
    final url = Uri.parse("$supabaseUrl/rest/v1/posts?id=eq.$id");
    final response = await http.patch(
      url,
      headers: {
        'apikey' : publishableKey,
        'content-type' : 'application/json',
        'Prefer' : 'return=representation',
      },
      body: jsonEncode({
        'title' : title,
      })
    );

    if( response.statusCode == 204){
      print("Data Updated Successfully");
    } else {
      print("Not Updated ${response.statusCode}");
    }
  }



}
