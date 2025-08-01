import 'dart:convert';

import 'package:api_example/models/shopping_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ShoppingApi extends StatefulWidget {
  const ShoppingApi({super.key});

  @override
  State<ShoppingApi> createState() => _ShoppingApiState();
}

class _ShoppingApiState extends State<ShoppingApi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getData(),
        builder: (context, snapshort) {
          if (snapshort.hasError) {
            return Center(child: Text(snapshort.error.toString()));
          }

          if (snapshort.hasData) {
            return ListView.builder(
              itemCount: snapshort.data!.length,
              itemBuilder: (_, index) {
                final data = snapshort.data![index];
                return ListTile(
                  title: Text(data.title!),
                  subtitle: Text(data.rating!.count.toString()),
                );
              },
            );
          }
          return Center(child: CircularProgressIndicator.adaptive());
        },
      ),
    );
  }

  Future<List<ShoppingModel>> getData() async {
    final http.Response res = await http.get(
      Uri.parse("https://fakestoreapi.com/products"),
    );
    if (res.statusCode == 200) {
      final decodedValue = json.decode(res.body) as List;
      final data = decodedValue
          .map(
            (product) => ShoppingModel.fromJson(product),
          )
          .toList();
      return data;
    } else {
      throw Exception("Faild to fatch data!");
    }
  }
}
