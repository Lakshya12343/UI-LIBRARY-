import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'theme.dart';

const pillButtonCode = '''
import 'package:material_ui/material_ui.dart';

class PillButton extends StatefulWidget {
  const PillButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  State<PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<PillButton> {
  bool down = false;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Listener(
      onPointerDown: (_) => setState(() => down = true),
      onPointerUp: (_) => setState(() => down = false),
      onPointerCancel: (_) => setState(() => down = false),
      child: AnimatedScale(
        scale: down && !still ? 0.97 : 1,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: FilledButton(
          onPressed: widget.onPressed,
          style: FilledButton.styleFrom(shape: const StadiumBorder()),
          child: Text(widget.label),
        ),
      ),
    );
  }
}
''';

const _tips = [
  'Keep the press scale small. 0.97 is felt without looking bouncy.',
  'Skip the motion when the system asks to reduce animations.',
  'Use one filled button per screen for the main action.',
];

class PillButton extends StatefulWidget {
  const PillButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  State<PillButton> createState() => _PillButtonState();
}

class _PillButtonState extends State<PillButton> {
  bool down = false;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Listener(
      onPointerDown: (_) => setState(() => down = true),
      onPointerUp: (_) => setState(() => down = false),
      onPointerCancel: (_) => setState(() => down = false),
      child: AnimatedScale(
        scale: down && !still ? 0.97 : 1,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: FilledButton(
          onPressed: widget.onPressed,
          style: FilledButton.styleFrom(shape: const StadiumBorder()),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

class ComponentDetail extends StatelessWidget {
  const ComponentDetail({super.key});

  Widget _preview(BuildContext context) => Container(
        height: 180,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: PillButton(label: 'Build', onPressed: () {}),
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
                  await Clipboard.setData(
                      const ClipboardData(text: pillButtonCode));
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
                    pillButtonCode,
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
          for (final tip in _tips)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(tip, style: workSans(14)),
            ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final title = Text('Pill button', style: workSans(18, 600));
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
