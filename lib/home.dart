import 'package:material_ui/material_ui.dart';

import 'theme.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.onSearch});

  final ValueChanged<String> onSearch;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final query = TextEditingController();

  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  void submit() {
    final text = query.text.trim();
    query.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    widget.onSearch(text);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              const Icon(Icons.emergency, color: clay, size: 40),
              const SizedBox(height: 16),
              const Text(
                'What do you want to build?',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'Comfortaa', fontSize: 30),
              ),
              const SizedBox(height: 24),
              Material(
                color: Colors.transparent,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: colors.outlineVariant),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      TextField(
                        key: const Key('home-search'),
                        controller: query,
                        style: workSans(16),
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => submit(),
                        decoration: const InputDecoration(
                          hintText: 'Search components',
                          border: InputBorder.none,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                              onPressed: () {}, icon: const Icon(Icons.add)),
                          ActionChip(
                            label: Text('All', style: workSans(13, 500)),
                            shape: const StadiumBorder(),
                            onPressed: () {},
                          ),
                          const Spacer(),
                          IconButton.filled(
                              tooltip: 'Find',
                              onPressed: submit,
                              icon: const Icon(Icons.arrow_upward)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
