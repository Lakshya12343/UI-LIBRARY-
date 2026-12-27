import 'package:material_ui/material_ui.dart';

import 'auth.dart';
import 'theme.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key, required this.child});

  final Widget child;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final AuthService auth = AuthScope.of(context);
  late final Stream<bool> changes = auth.changes;

  @override
  Widget build(BuildContext context) => StreamBuilder<bool>(
        stream: changes,
        builder: (context, snapshot) => snapshot.data ?? auth.signedIn
            ? widget.child
            : const LoginView(),
      );
}

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool creating = false;
  bool busy = false;
  String? error;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (busy) return;
    final address = email.text.trim();
    if (!address.contains('@')) {
      setState(() => error = 'Enter a valid email address.');
      return;
    }
    if (password.text.length < 6) {
      setState(() => error = 'Use at least 6 characters for the password.');
      return;
    }
    final auth = AuthScope.of(context);
    setState(() {
      busy = true;
      error = null;
    });
    String? failure;
    try {
      creating
          ? await auth.signUp(address, password.text)
          : await auth.signIn(address, password.text);
    } on AuthFailure catch (e) {
      failure = e.message;
    } catch (e) {
      debugPrint('Login failed: $e');
      failure = 'Something went wrong. Try again.';
    }
    if (!mounted) return;
    setState(() {
      busy = false;
      error = failure;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'UI LIBRARY',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Iceland',
                        fontSize: 40,
                        letterSpacing: 2),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    creating ? 'Create your account' : 'Welcome back',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontFamily: 'Comfortaa', fontSize: 28),
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    key: const Key('auth-email'),
                    controller: email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autocorrect: false,
                    decoration: const InputDecoration(
                        labelText: 'Email', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const Key('auth-password'),
                    controller: password,
                    obscureText: true,
                    onSubmitted: (_) => submit(),
                    decoration: const InputDecoration(
                        labelText: 'Password', border: OutlineInputBorder()),
                  ),
                  if (error case final message?) ...[
                    const SizedBox(height: 12),
                    Text(message,
                        style: workSans(13).copyWith(color: colors.error)),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    key: const Key('auth-submit'),
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.onSurface,
                      foregroundColor: colors.surface,
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: busy ? null : submit,
                    child: Text(
                        busy
                            ? 'Please wait'
                            : creating
                                ? 'Create account'
                                : 'Sign in',
                        style: const TextStyle(
                            fontFamily: 'WorkSans', fontSize: 15)),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: busy
                        ? null
                        : () => setState(() {
                              creating = !creating;
                              error = null;
                            }),
                    child: Text(creating
                        ? 'I already have an account'
                        : 'Create an account'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
