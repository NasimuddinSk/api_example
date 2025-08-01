import 'package:api_example/pages/shopping_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ShoppingApi()),
                );
              },
              child: Text("Shopping Api"),
            ),
            ElevatedButton(
              onPressed: () {},
              child: Text("Users Api"),
            ),
          ],
        ),
      ),
    );
  }
}
