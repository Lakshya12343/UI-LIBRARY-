import 'package:material_ui/material_ui.dart';

import 'components.dart';
import 'search.dart';
import 'theme.dart';

class ComponentList extends StatefulWidget {
  const ComponentList({
    super.key,
    required this.onTap,
    this.initialQuery = '',
    this.only,
  });

  final ValueChanged<Component> onTap;
  final String initialQuery;

  /// When set, only components with these names are listed.
  final Set<String>? only;

  @override
  State<ComponentList> createState() => _ComponentListState();
}

class _ComponentListState extends State<ComponentList> {
  late String query = widget.initialQuery;

  @override
  Widget build(BuildContext context) {
    final matches = [
      for (final c in searchComponents(query, components))
        if (widget.only?.contains(c.name) ?? true) c,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          key: const Key('component-search'),
          initialValue: widget.initialQuery,
          style: workSans(15),
          decoration: const InputDecoration(hintText: 'Describe what you need'),
          onChanged: (value) => setState(() => query = value),
        ),
        if (matches.isEmpty)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
                (widget.only?.isEmpty ?? false)
                    ? 'Nothing saved yet.'
                    : 'No matches.',
                style: workSans(14)),
          ),
        Expanded(
          child: ListView(
            children: [
              for (final c in matches)
                ListTile(
                  shape: const StadiumBorder(),
                  title: Text(c.name, style: workSans(15, 500)),
                  subtitle: Text(c.description, style: workSans(13)),
                  onTap: () => widget.onTap(c),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
