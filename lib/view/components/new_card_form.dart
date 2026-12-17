import 'package:flutter/material.dart';
import 'package:mio_app/models/transit_card.dart';

/// Form to register a new card.
class NewCardForm extends StatefulWidget {
  final Function(TransitCard card) onAdd;

  const NewCardForm({super.key, required this.onAdd});

  @override
  State<NewCardForm> createState() => _NewCardFormState();
}

class _NewCardFormState extends State<NewCardForm> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _ownerController = TextEditingController();

  void _submit() {
    final number = _numberController.text.trim();
    final owner = _ownerController.text.trim();
    if (number.isEmpty || owner.isEmpty) {
      return;
    }
    widget.onAdd(TransitCard(number: number, owner: owner));
    _numberController.clear();
    _ownerController.clear();
  }

  @override
  void dispose() {
    _numberController.dispose();
    _ownerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _numberController,
              decoration: const InputDecoration(labelText: 'Número'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _ownerController,
              decoration: const InputDecoration(labelText: 'Titular'),
            ),
          ),
          IconButton(icon: const Icon(Icons.add), onPressed: () => _submit()),
        ],
      ),
    );
  }
}
