import 'package:material_ui/material_ui.dart';

import 'components.dart';
import 'theme.dart';

class ComponentList extends StatefulWidget {
  const ComponentList({super.key, required this.onTap, this.search = false});

  final ValueChanged<Component> onTap;
  final bool search;

  @override
  State<ComponentList> createState() => _ComponentListState();
}

class _ComponentListState extends State<ComponentList> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final text = query.trim().toLowerCase();
    final matches = [
      for (final c in components)
        if (c.name.toLowerCase().contains(text)) c,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.search)
          TextField(
            key: const Key('component-search'),
            style: workSans(15),
            decoration: const InputDecoration(hintText: 'Search by name'),
            onChanged: (value) => setState(() => query = value),
          ),
        if (matches.isEmpty)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('No matches.', style: workSans(14)),
          ),
        Expanded(
          child: ListView(
            children: [
              for (final c in matches)
                ListTile(
                  shape: const StadiumBorder(),
                  title: Text(c.name, style: workSans(15, 500)),
                  onTap: () => widget.onTap(c),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
