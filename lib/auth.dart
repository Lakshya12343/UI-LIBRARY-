import 'package:flutter/widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthFailure implements Exception {
  const AuthFailure(this.message);
  final String message;
}

abstract class AuthService {
  String? get email;
  bool get signedIn;
  Stream<bool> get changes;
  Future<void> signIn(String email, String password);
  Future<void> signUp(String email, String password);
  Future<void> signOut();
}

/// Used by widget tests that are not about login. main() passes the real one.
class NoAuth implements AuthService {
  const NoAuth();

  @override
  String? get email => null;
  @override
  bool get signedIn => true;
  @override
  Stream<bool> get changes => const Stream.empty();
  @override
  Future<void> signIn(String email, String password) async {}
  @override
  Future<void> signUp(String email, String password) async {}
  @override
  Future<void> signOut() async {}
}

class SupabaseAuthService implements AuthService {
  const SupabaseAuthService();

  static Future<void> start() => Supabase.initialize(
        url: const String.fromEnvironment('SUPABASE_URL'),
        publishableKey: const String.fromEnvironment('SUPABASE_KEY'),
      );

  GoTrueClient get _auth => Supabase.instance.client.auth;

  @override
  String? get email => _auth.currentUser?.email;
  @override
  bool get signedIn => _auth.currentSession != null;
  @override
  Stream<bool> get changes =>
      _auth.onAuthStateChange.map((state) => state.session != null);

  @override
  Future<void> signIn(String email, String password) => _guard(() async {
        await _auth.signInWithPassword(email: email, password: password);
      });

  @override
  Future<void> signUp(String email, String password) => _guard(() async {
        final response =
            await _auth.signUp(email: email, password: password);
        if (response.session == null) {
          throw const AuthFailure(
              'Account created. Confirm your email, then sign in.');
        }
      });

  @override
  Future<void> signOut() => _auth.signOut();

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on AuthRetryableFetchException {
      throw const AuthFailure('No connection. Check the internet and retry.');
    } on AuthException catch (error) {
      throw AuthFailure(error.message);
    }
  }
}

class AuthScope extends InheritedWidget {
  const AuthScope({super.key, required this.auth, required super.child});

  final AuthService auth;

  static AuthService of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AuthScope>()!.auth;

  @override
  bool updateShouldNotify(AuthScope oldWidget) => auth != oldWidget.auth;
}
