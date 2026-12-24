import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ltmo/screens/auth/login_screen.dart';
import 'package:ltmo/services/push_notification_service.dart';

Future<void> _pumpLogin(WidgetTester tester) async {
  await tester.pumpWidget(
    const ProviderScope(child: MaterialApp(home: LoginScreen())),
  );
}

void main() {
  testWidgets('Android offers Google sign-in', (tester) async {
    await _pumpLogin(tester);

    expect(find.text('Se connecter'), findsWidgets);
    expect(find.text('Continuer avec Google'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('iOS hides Google sign-in', (tester) async {
    await _pumpLogin(tester);

    expect(find.text('Se connecter'), findsWidgets);
    expect(find.text('Continuer avec Google'), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  test('push is skipped when Firebase is not configured', () async {
    var registered = false;

    await PushNotificationService.instance.init(
      onTokenReady: (_) async => registered = true,
    );
    await PushNotificationService.instance.deleteToken();

    expect(registered, isFalse);
  });
}
