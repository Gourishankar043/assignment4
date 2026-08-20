import 'package:flutter/material.dart';

class FilterSection extends StatelessWidget {

  final String selected;

  final Function(String) onChanged;

  const FilterSection({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    final filters = [
      "All",
      "Income",
      "Expense",
    ];

    return Wrap(

      spacing: 10,

      runSpacing: 10,

      children: filters.map((filter) {

        return ChoiceChip(

          label: Text(filter),

          selected: selected == filter,

          onSelected: (_) {

            onChanged(filter);

          },

        );

      }).toList(),

    );

  }

}