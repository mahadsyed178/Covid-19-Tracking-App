import 'dart:convert';
import 'package:covid_tracker_app/Model/WorldStateModel.dart';
import 'package:http/http.dart' as http;

import 'package:covid_tracker_app/Utilities/app_url.dart';

class StateServices {
  Future<WorldStateModel> fetchWorldStatesRecords() async {
    final response =
    await http.get(Uri.parse(AppUrl.worldStatesApi));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return WorldStateModel.fromJson(data);
    } else {
      throw Exception(
          'API failed: ${response.statusCode}');
    }
  }
  Future<List<dynamic>> countriesListApi() async {
    var data;
    final response =
    await http.get(Uri.parse(AppUrl.countriesList));

    if (response.statusCode == 200) {
      data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception(
          'API failed: ${response.statusCode}');
    }
  }
}
