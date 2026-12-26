import 'package:material_ui/material_ui.dart';

import 'components.dart';

const thinkingAsteriskCode = '''
import 'package:material_ui/material_ui.dart';

class ThinkingAsterisk extends StatefulWidget {
  const ThinkingAsterisk({super.key});

  @override
  State<ThinkingAsterisk> createState() => _ThinkingAsteriskState();
}

class _ThinkingAsteriskState extends State<ThinkingAsterisk>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      controller.stop();
    } else if (!controller.isAnimating) {
      controller.repeat();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: controller,
      child: const Icon(Icons.emergency, color: Color(0xFFD97757), size: 56),
    );
  }
}
''';

class ThinkingAsterisk extends StatefulWidget {
  const ThinkingAsterisk({super.key});

  @override
  State<ThinkingAsterisk> createState() => _ThinkingAsteriskState();
}

class _ThinkingAsteriskState extends State<ThinkingAsterisk>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      controller.stop();
    } else if (!controller.isAnimating) {
      controller.repeat();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: controller,
      child: const Icon(Icons.emergency, color: Color(0xFFD97757), size: 56),
    );
  }
}

const fadeUpCode = '''
import 'package:material_ui/material_ui.dart';

class FadeUp extends StatefulWidget {
  const FadeUp({super.key, required this.children});

  final List<Widget> children;

  @override
  State<FadeUp> createState() => _FadeUpState();
}

class _FadeUpState extends State<FadeUp> with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );
  bool started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      controller.value = 1;
    } else if (!started) {
      controller.forward();
    }
    started = true;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void replay() {
    if (!MediaQuery.disableAnimationsOf(context)) controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.children.length;
    final step = count > 1 ? 0.4 / (count - 1) : 0.0;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: replay,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (i, child) in widget.children.indexed)
              _rise(child, i * step),
          ],
        ),
      ),
    );
  }

  Widget _rise(Widget child, double start) {
    final t = Interval(start, start + 0.55, curve: Curves.easeOut)
        .transform(controller.value);
    return Opacity(
      opacity: t,
      child: Transform.translate(
        offset: Offset(0, 10 * (1 - t)),
        child: Padding(padding: const EdgeInsets.all(6), child: child),
      ),
    );
  }
}
''';

class FadeUp extends StatefulWidget {
  const FadeUp({super.key, required this.children});

  final List<Widget> children;

  @override
  State<FadeUp> createState() => _FadeUpState();
}

class _FadeUpState extends State<FadeUp> with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );
  bool started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      controller.value = 1;
    } else if (!started) {
      controller.forward();
    }
    started = true;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void replay() {
    if (!MediaQuery.disableAnimationsOf(context)) controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.children.length;
    final step = count > 1 ? 0.4 / (count - 1) : 0.0;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: replay,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (i, child) in widget.children.indexed)
              _rise(child, i * step),
          ],
        ),
      ),
    );
  }

  Widget _rise(Widget child, double start) {
    final t = Interval(start, start + 0.55, curve: Curves.easeOut)
        .transform(controller.value);
    return Opacity(
      opacity: t,
      child: Transform.translate(
        offset: Offset(0, 10 * (1 - t)),
        child: Padding(padding: const EdgeInsets.all(6), child: child),
      ),
    );
  }
}

const pressCardCode = '''
import 'package:material_ui/material_ui.dart';

class PressCard extends StatefulWidget {
  const PressCard({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  State<PressCard> createState() => _PressCardState();
}

class _PressCardState extends State<PressCard> {
  bool down = false;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTapDown: (_) => setState(() => down = true),
      onTapUp: (_) => setState(() => down = false),
      onTapCancel: () => setState(() => down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: down && !still ? 0.97 : 1,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: Container(
          width: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(widget.label, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
''';

class PressCard extends StatefulWidget {
  const PressCard({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  State<PressCard> createState() => _PressCardState();
}

class _PressCardState extends State<PressCard> {
  bool down = false;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTapDown: (_) => setState(() => down = true),
      onTapUp: (_) => setState(() => down = false),
      onTapCancel: () => setState(() => down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: down && !still ? 0.97 : 1,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: Container(
          width: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(widget.label, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}

const animationEntries = <Component>[
  Component(
    name: 'Thinking asterisk',
    description: 'A clay logo that slowly turns while something loads.',
    tags: ['loading', 'spinner', 'rotate', 'progress', 'wait'],
    isAnimation: true,
    preview: ThinkingAsterisk(),
    code: thinkingAsteriskCode,
    tips: [
      'Show it only while work is happening.',
      'Keep it still when the system asks to reduce animations.',
    ],
  ),
  Component(
    name: 'Fade-up entrance',
    description: 'Lines rise and appear one after another. Tap to replay.',
    tags: ['fade', 'stagger', 'reveal', 'appear', 'transition'],
    isAnimation: true,
    preview: FadeUp(
      children: [Text('Plan'), Text('Build'), Text('Ship')],
    ),
    code: fadeUpCode,
    tips: [
      'Move things by 8 to 12 pixels. More feels slow.',
      'Keep the stagger short so nobody waits to read.',
    ],
  ),
  Component(
    name: 'Press scale',
    description: 'A card that shrinks slightly while held.',
    tags: ['card', 'press', 'tap', 'scale', 'feedback'],
    isAnimation: true,
    preview: PressCard(label: 'Hold me'),
    code: pressCardCode,
    tips: [
      'Use it on cards that open something.',
      'Do not bounce or overshoot.',
    ],
  ),
];
