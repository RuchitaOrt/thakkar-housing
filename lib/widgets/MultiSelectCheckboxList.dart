import 'package:flutter/material.dart';
import 'package:thakker_housing/widgets/TextWithAsterisk.dart';

class MultiSelectCheckboxList extends StatefulWidget {
  final List<String> items;
  final List<String> selectedItems;
  final ValueChanged<List<String>> onChanged;
  final String label;

  const MultiSelectCheckboxList({
    super.key,
    required this.items,
    required this.selectedItems,
    required this.onChanged,
    required this.label,
  });

  @override
  State<MultiSelectCheckboxList> createState() =>
      _MultiSelectCheckboxListState();
}

class _MultiSelectCheckboxListState extends State<MultiSelectCheckboxList> {
  late List<String> _tempSelectedItems;

  @override
  void initState() {
    super.initState();
    _tempSelectedItems = List.from(widget.selectedItems);
  }

  void _onItemChanged(bool? value, String item) {
    setState(() {
      if (value == true) {
        _tempSelectedItems.add(item);
      } else {
        _tempSelectedItems.remove(item);
      }
    });
    widget.onChanged(_tempSelectedItems);
  }



  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       TextWithAsterisk(text: widget.label),
        const SizedBox(height: 8),
        // Select All
       
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 100),
          child: ListView.builder(

            shrinkWrap: true,
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              final item = widget.items[index];
              return CheckboxListTile(
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                visualDensity: VisualDensity.compact,
                contentPadding: EdgeInsets.zero,
                title: Text(item),
                value: _tempSelectedItems.contains(item),
                onChanged: (value) => _onItemChanged(value, item),
              );
            },
          ),
        ),
      ],
    );
  }
}
