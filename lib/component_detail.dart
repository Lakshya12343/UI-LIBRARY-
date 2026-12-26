import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'components.dart';
import 'saved.dart';
import 'theme.dart';

class ComponentDetail extends StatelessWidget {
  const ComponentDetail(
      {super.key, required this.component, required this.saved});

  final Component component;
  final SavedList saved;

  Widget _preview(BuildContext context) => Container(
        height: 180,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: component.preview,
      );

  Widget _code(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                tooltip: 'Copy code',
                icon: const Icon(Icons.copy, size: 20),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: component.code));
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Code copied')));
                },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    component.code,
                    style: const TextStyle(
                        fontFamily: 'JetBrainsMono',
                        fontSize: 13,
                        height: 1.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      );

  Widget _tipList() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final tip in component.tips)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(tip, style: workSans(14)),
            ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final title = Row(
      children: [
        Expanded(child: Text(component.name, style: workSans(18, 600))),
        ListenableBuilder(
          listenable: saved,
          builder: (context, _) {
            final isSaved = saved.names.contains(component.name);
            return IconButton(
              tooltip: isSaved ? 'Remove from saved' : 'Save',
              icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
              onPressed: () => saved.toggle(component.name),
            );
          },
        ),
      ],
    );
    return Padding(
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (context, box) {
          if (box.maxWidth >= 600) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        title,
                        const SizedBox(height: 12),
                        _preview(context),
                        const SizedBox(height: 16),
                        _tipList(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(child: _code(context)),
              ],
            );
          }
          return DefaultTabController(
            length: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                title,
                const SizedBox(height: 12),
                _preview(context),
                const TabBar(tabs: [Tab(text: 'Code'), Tab(text: 'Tips')]),
                const SizedBox(height: 12),
                Expanded(
                  child: TabBarView(
                    children: [
                      _code(context),
                      SingleChildScrollView(child: _tipList()),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
