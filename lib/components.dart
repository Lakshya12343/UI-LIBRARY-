import 'package:material_ui/material_ui.dart';

import 'animations.dart';

class Component {
  const Component({
    required this.name,
    required this.description,
    required this.tags,
    required this.preview,
    required this.code,
    required this.tips,
    this.isAnimation = false,
  });

  final String name;
  final String description;
  final List<String> tags;
  final Widget preview;
  final String code;
  final List<String> tips;
  final bool isAnimation;
}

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

const inputCardCode = '''
import 'package:material_ui/material_ui.dart';

class InputCard extends StatelessWidget {
  const InputCard({super.key, required this.hint, required this.onSend});

  final String hint;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
              ),
            ),
            IconButton.filled(
              tooltip: 'Send',
              onPressed: onSend,
              icon: const Icon(Icons.arrow_upward),
            ),
          ],
        ),
      ),
    );
  }
}
''';

class InputCard extends StatelessWidget {
  const InputCard({super.key, required this.hint, required this.onSend});

  final String hint;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: hint,
                border: InputBorder.none,
              ),
            ),
            IconButton.filled(
              tooltip: 'Send',
              onPressed: onSend,
              icon: const Icon(Icons.arrow_upward),
            ),
          ],
        ),
      ),
    );
  }
}

const toggleChipCode = '''
import 'package:material_ui/material_ui.dart';

class ToggleChip extends StatefulWidget {
  const ToggleChip({super.key, required this.label});

  final String label;

  @override
  State<ToggleChip> createState() => _ToggleChipState();
}

class _ToggleChipState extends State<ToggleChip> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(widget.label),
      shape: const StadiumBorder(),
      selected: selected,
      onSelected: (value) => setState(() => selected = value),
    );
  }
}
''';

class ToggleChip extends StatefulWidget {
  const ToggleChip({super.key, required this.label});

  final String label;

  @override
  State<ToggleChip> createState() => _ToggleChipState();
}

class _ToggleChipState extends State<ToggleChip> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(widget.label),
      shape: const StadiumBorder(),
      selected: selected,
      onSelected: (value) => setState(() => selected = value),
    );
  }
}

final components = <Component>[
  Component(
    name: 'Pill button',
    description: 'A rounded button that shrinks slightly when pressed.',
    tags: const ['press', 'tap', 'action', 'submit', 'confirm', 'cta', 'scale', 'animation'],
    preview: PillButton(label: 'Build', onPressed: () {}),
    code: pillButtonCode,
    tips: const [
      'Keep the press scale small. 0.97 is felt without looking bouncy.',
      'Skip the motion when the system asks to reduce animations.',
      'Use one filled button per screen for the main action.',
    ],
  ),
  Component(
    name: 'Input card',
    description: 'A bordered text box with a send button.',
    tags: const ['input', 'text', 'field', 'message', 'send', 'chat', 'prompt', 'compose', 'type', 'form'],
    preview: Padding(
      padding: const EdgeInsets.all(16),
      child: InputCard(hint: 'Ask for anything', onSend: () {}),
    ),
    code: inputCardCode,
    tips: const [
      'A hairline border is enough. Skip heavy shadows.',
      'Keep the send button in the same corner on every screen.',
    ],
  ),
  const Component(
    name: 'Filter chip',
    description: 'A small toggle for switching a filter on or off.',
    tags: ['toggle', 'select', 'tag', 'category', 'option', 'choice', 'switch'],
    preview: ToggleChip(label: 'Animations'),
    code: toggleChipCode,
    tips: [
      'Keep labels to one or two words.',
      'Show the selected state with a check, not only a color change.',
    ],
  ),
  ...animationEntries,
];
