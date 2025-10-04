//Calling Data from an external API
import 'package:http/http.dart' as http;
//import this dart convert package within dart to convert string to map
import 'dart:convert';

void main() async {
  var url = Uri.https('jsonplaceholder.typicode.com', 'users/1');
  final res = await http.get(url);
  //JsonEncode converts to JSON format, meanwhile JsonDecode converts from json format to soemthing else
  //print(jsonDecode(res.body));
  //Finally calling data 'name'  from an external API
  print(jsonDecode(res.body)['name']);
}

void get() {}
