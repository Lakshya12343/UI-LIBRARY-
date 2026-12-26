import 'package:material_ui/material_ui.dart';

import 'component_detail.dart';
import 'component_list.dart';
import 'components.dart';
import 'home.dart';
import 'saved.dart';
import 'settings.dart';
import 'theme.dart';

const sections = [
  (Icons.chat_bubble_outline, 'Chats'),
  (Icons.menu_book_outlined, 'Library'),
  (Icons.widgets_outlined, 'Components'),
  (Icons.animation, 'Animations'),
  (Icons.bookmark_border, 'Saved'),
];

const componentsSection = 2;
const animationsSection = 3;
const savedSection = 4;

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.store, required this.theme});

  final SavedStore store;
  final ThemeSetting theme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int? selected;
  Component? open;
  String query = '';
  HomeFilter? filter;
  int searches = 0;
  late final SavedList saved = SavedList(widget.store);

  bool get listing =>
      selected == componentsSection ||
      selected == animationsSection ||
      selected == savedSection;

  void select(int? section) => setState(() {
        selected = section;
        query = '';
        filter = null;
      });

  void search(String text, HomeFilter chosen) => setState(() {
        selected = chosen == HomeFilter.animations
            ? animationsSection
            : componentsSection;
        query = text;
        filter = chosen;
        searches++;
      });

  @override
  void initState() {
    super.initState();
    saved.ready;
  }

  @override
  void dispose() {
    saved.dispose();
    super.dispose();
  }

  Widget componentList(ValueChanged<Component> onTap) => ListenableBuilder(
        listenable: saved,
        builder: (context, _) => ComponentList(
          key: ValueKey((selected, searches)),
          initialQuery: query,
          only: selected == savedSection ? saved.names : null,
          animations: selected == animationsSection,
          includeAnimations: switch (filter) {
            HomeFilter.all => true,
            HomeFilter.components => false,
            _ => null,
          },
          onTap: onTap,
        ),
      );

  void openDetail(Component component) => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            appBar: AppBar(backgroundColor: Colors.transparent),
            body: SafeArea(
              child: ComponentDetail(component: component, saved: saved),
            ),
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
        onPressed: () {
          open = null;
          select(null);
        },
        icon: const Icon(Icons.add),
      );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 840 && size.height >= 500;
    final title = selected == null ? 'Recents' : sections[selected!].$2;
    final current = open;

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
                      select(i);
                      Navigator.pop(context);
                    },
                  ),
                ListTile(
                  shape: const StadiumBorder(),
                  leading: const Icon(Icons.settings_outlined),
                  title: Text('Settings', style: workSans(15, 500)),
                  onTap: () {
                    Navigator.pop(context);
                    showSettings(this.context, widget.theme);
                  },
                ),
              ],
            ),
          ),
        ),
        body: listing
            ? Padding(
                padding: const EdgeInsets.all(12),
                child: componentList(openDetail),
              )
            : HomeView(onSearch: search),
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
                        onPressed: () => select(i),
                        icon: Icon(s.$1),
                      ),
                    const Spacer(),
                    IconButton(
                      tooltip: 'Settings',
                      onPressed: () => showSettings(context, widget.theme),
                      icon: const CircleAvatar(
                          backgroundColor: clay, radius: 18),
                    ),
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
                      if (listing)
                        Expanded(
                          child: componentList(
                              (c) => setState(() => open = c)),
                        )
                      else
                        Text('Nothing here yet.', style: workSans(14)),
                    ],
                  ),
                )),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: card(current == null
                    ? HomeView(onSearch: search)
                    : ComponentDetail(
                        key: ValueKey(current.name),
                        component: current,
                        saved: saved,
                      )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
