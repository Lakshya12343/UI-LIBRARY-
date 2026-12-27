import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_library/auth.dart';
import 'package:ui_library/main.dart';

class FakeAuth implements AuthService {
  final controller = StreamController<bool>.broadcast(sync: true);

  @override
  String? email;
  @override
  bool get signedIn => email != null;
  @override
  Stream<bool> get changes => controller.stream;

  @override
  Future<void> signIn(String address, String password) async {
    if (password != 'secret1') throw const AuthFailure('Wrong password.');
    email = address;
    controller.add(true);
  }

  @override
  Future<void> signUp(String address, String password) =>
      signIn(address, password);

  @override
  Future<void> signOut() async {
    email = null;
    controller.add(false);
  }
}

void main() {
  testWidgets('sign in, then sign out', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(UiLibraryApp(auth: FakeAuth()));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);

    Future<void> submit(String password) async {
      await tester.enterText(
          find.byKey(const Key('auth-email')), 'a@example.com');
      await tester.enterText(
          find.byKey(const Key('auth-password')), password);
      await tester.tap(find.byKey(const Key('auth-submit')));
      await tester.pumpAndSettle();
    }

    await submit('wrong-one');
    expect(find.text('Wrong password.'), findsOneWidget);
    await submit('secret1');
    expect(find.text('What do you want to build?'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });
}
