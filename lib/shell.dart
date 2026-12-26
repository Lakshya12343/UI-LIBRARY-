import 'package:material_ui/material_ui.dart';

import 'component_detail.dart';
import 'home.dart';
import 'theme.dart';

const sections = [
  (Icons.search, 'Search'),
  (Icons.chat_bubble_outline, 'Chats'),
  (Icons.menu_book_outlined, 'Library'),
  (Icons.widgets_outlined, 'Components'),
  (Icons.animation, 'Animations'),
  (Icons.bookmark_border, 'Saved'),
];

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int? selected;
  bool showDetail = false;

  Widget componentList(VoidCallback onTap) => ListTile(
        shape: const StadiumBorder(),
        title: Text('Pill button', style: workSans(15, 500)),
        onTap: onTap,
      );

  void openDetail() => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            appBar: AppBar(backgroundColor: Colors.transparent),
            body: const SafeArea(child: ComponentDetail()),
          ),
        ),
      );

  Widget card(Widget child) => Material(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: child,
      );

  Widget newButton() => IconButton.filled(
        tooltip: 'New',
        onPressed: () => setState(() {
          selected = null;
          showDetail = false;
        }),
        icon: const Icon(Icons.add),
      );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 840 && size.height >= 500;
    final title = selected == null ? 'Recents' : sections[selected!].$2;

    if (!wide) {
      return Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent),
        drawer: Drawer(
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('UI LIBRARY',
                      style: TextStyle(
                          fontFamily: 'Iceland',
                          fontSize: 32,
                          letterSpacing: 2)),
                ),
                for (final (i, s) in sections.indexed)
                  ListTile(
                    shape: const StadiumBorder(),
                    selected: selected == i,
                    selectedTileColor:
                        Theme.of(context).colorScheme.outlineVariant,
                    leading: Icon(s.$1),
                    title: Text(s.$2, style: workSans(15, 500)),
                    onTap: () {
                      setState(() => selected = i);
                      Navigator.pop(context);
                    },
                  ),
              ],
            ),
          ),
        ),
        body: selected == 3
            ? ListView(
                padding: const EdgeInsets.all(12),
                children: [componentList(openDetail)],
              )
            : const HomeView(),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 72,
                child: card(Column(
                  children: [
                    const SizedBox(height: 12),
                    newButton(),
                    const SizedBox(height: 12),
                    for (final (i, s) in sections.indexed)
                      IconButton(
                        tooltip: s.$2,
                        style: IconButton.styleFrom(
                          backgroundColor: selected == i
                              ? Theme.of(context).colorScheme.outlineVariant
                              : null,
                        ),
                        onPressed: () => setState(() => selected = i),
                        icon: Icon(s.$1),
                      ),
                    const Spacer(),
                    const CircleAvatar(backgroundColor: clay, radius: 18),
                    const SizedBox(height: 12),
                  ],
                )),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: size.width * 0.35,
                child: card(Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: workSans(18, 600)),
                      const SizedBox(height: 12),
                      if (selected == 3)
                        componentList(() => setState(() => showDetail = true))
                      else
                        Text('Nothing here yet.', style: workSans(14)),
                    ],
                  ),
                )),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: card(
                    showDetail ? const ComponentDetail() : const HomeView()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
