// Copyright (c) 2024-2026 Srinivas Rao Tammireddy (@srinu2003)
// Source: https://github.com/srinu2003/Flutter-Lab
// License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
// Utilizing GitHub API service
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<List<dynamic>> fetchRepos(String username) async {
  final response =
      await http.get(Uri.parse('https://api.github.com/users/$username/repos'));
  if (response.statusCode == 200) {
    return json.decode(response.body);
  } else {
    throw Exception('Failed to load repos');
  }
}
