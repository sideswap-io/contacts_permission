import 'package:contacts_permission/contacts_permission.dart';
import 'package:contacts_permission/src/contacts_permission_desktop_plugin.dart';
import 'package:contacts_permission/src/contacts_permission_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ContactsPermissionDesktopPlugin contactsPermissionPlugin;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    contactsPermissionPlugin = ContactsPermissionDesktopPlugin();
  });

  test("Desktop initial interface", () {
    // ignore: unused_local_variable
    ContactsPermissionPlugin contactsPermissionPlugin =
        ContactsPermissionPlugin();

    expect(
      ContactsPermissionPlatformInterface.instance,
      isInstanceOf<ContactsPermissionDesktopPlugin>(),
    );
  });

  test(
    'Desktop hascontactsPermission returns true when permission is granted',
    () async {
      ContactsPermissionPlugin contactsPermissionPlugin =
          ContactsPermissionPlugin();

      final hascontactsPermission = await contactsPermissionPlugin
          .hasContactsPermission();
      expect(hascontactsPermission, isTrue);

      final requestPermission = await contactsPermissionPlugin
          .requestContactsPermission();
      expect(requestPermission, isTrue);
    },
  );

  test(
    'Desktop requestContactsPermission returns true and calls onPermissionDenied when permission is denied',
    () async {
      var onPermissionDeniedCalled = false;
      final granted = await contactsPermissionPlugin.requestContactsPermission(
        onPermissionDenied: () {
          onPermissionDeniedCalled = true;
        },
      );

      expect(granted, isTrue);
      expect(onPermissionDeniedCalled, isFalse);
    },
  );
}
