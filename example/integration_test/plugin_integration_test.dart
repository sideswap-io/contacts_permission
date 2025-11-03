// For more information about Flutter integration tests, please see
// https://docs.flutter.dev/cookbook/testing/integration/introduction

import 'package:contacts_permission/contacts_permission.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  setUpAll(() {
    IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets(
    'hascontactsPermission',
    (WidgetTester tester) async {
      final plugin = ContactsPermissionPlugin();
      final hascontactsPermission = await plugin.hasContactsPermission();

      if (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS) {
        expect(hascontactsPermission, false);
      } else {
        expect(hascontactsPermission, true);
      }
    },
  );
}
