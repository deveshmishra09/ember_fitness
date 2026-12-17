import 'package:flutter/material.dart';

class Divider extends StatelessWidget {
  const Divider({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      color: const Color(0xFFE5E5EA),
      margin: const EdgeInsets.only(left: 64),
    );
  }
}