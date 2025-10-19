import 'package:flutter/material.dart';

class CustomPopupMenu extends StatefulWidget {
  final void Function(int) onSelected;

  const CustomPopupMenu({required this.onSelected, super.key});

  @override
  State<CustomPopupMenu> createState() => _CustomPState();
}

class _CustomPState extends State<CustomPopupMenu> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      icon: const Icon(Icons.more_vert, color: Colors.white),
      onSelected: widget.onSelected,
      itemBuilder: (context) => const [
        PopupMenuItem(value: 1, child: Text('1 day')),
        PopupMenuItem(value: 7, child: Text('7 day')),
        PopupMenuItem(value: 30, child: Text('30 day')),
      ],
    );
  }
}
