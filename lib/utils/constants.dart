import 'package:flutter/material.dart';

const Color primaryColor = Colors.teal;
const Color secondaryColor = Colors.tealAccent;
const Color backgroundColor = Color(0xFFF5F5F5);

// Responsive Wrapper to make it look good on Desktop/Tablet
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  const ResponsiveContainer({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: child,
      ),
    );
  }
}