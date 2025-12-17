import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

@RoutePage()
class Products extends StatelessWidget {
  const Products({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text("Products page");
  }
}