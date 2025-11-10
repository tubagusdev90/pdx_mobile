import 'package:flutter/material.dart';

class ApproveStatus extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const ApproveStatus({
    super.key,
    required this.label,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // beri warna transparan / untuk debug alignment
      color: Colors.transparent,
      alignment: Alignment.center, // ✅ seluruh isi di tengah container
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center, // ✅ center secara vertikal di column
        crossAxisAlignment: CrossAxisAlignment.center, // ✅ center horizontal
        children: [
          Row(
            children: [
              SizedBox(
                height: 30,
                child: IconButton(
                  onPressed: onPressed,
                  icon: const Icon(
                    Icons.check_circle,
                    size: 30,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              SizedBox(
                height: 30,
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
