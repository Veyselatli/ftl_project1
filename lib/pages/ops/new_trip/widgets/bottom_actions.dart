import 'package:flutter/material.dart';

class BottomActions extends StatelessWidget {
  const BottomActions({super.key, required this.onSave, required this.onCancel});
  final VoidCallback onSave;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, -2)),
        ],
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          ElevatedButton(
            onPressed: onSave,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2BB673),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18),
            ),
            child: const Text('SAVE'),
          ),
          const SizedBox(width: 8),
          OutlinedButton(onPressed: onCancel, child: const Text('CANCEL')),
        ],
      ),
    );
  }
}
