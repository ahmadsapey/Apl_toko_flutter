import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/prodak_model.dart';

class ProdakHalper {
  /// Fetch list of products from FakeStoreAPI
  Future<List<ProdakModel>> fetchAll() async {
    final url = Uri.parse('https://fakestoreapi.com/products');
    final resp = await http.get(url);
    if (resp.statusCode != 200) throw Exception('Gagal mengambil produk');

    final body = json.decode(resp.body);
    if (body is! List) throw Exception('Response tidak berupa list');

    return body.map<ProdakModel>((e) => ProdakModel.fromJson(e)).toList();
  }
}
