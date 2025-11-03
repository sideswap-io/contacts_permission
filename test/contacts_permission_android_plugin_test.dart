import 'package:contacts_permission/contacts_permission.dart';
import 'package:contacts_permission/src/contacts_permission_android_plugin.dart';
import 'package:contacts_permission/src/contacts_permission_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  late ContactsPermissionAndroidPlugin contactsPermissionPlugin;

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    contactsPermissionPlugin = ContactsPermissionAndroidPlugin();

    // Override the MethodChannel used in the permission_handler package
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('flutter.baseflow.com/permissions/methods'),
          (MethodCall methodCall) async {
            switch (methodCall.method) {
              case 'checkPermissionStatus':
                return 1; // PermissionStatus.granted
              case 'requestPermissions':
                return {
                  Permission.contacts.value: 1,
                }; // PermissionStatus.granted
              default:
                return null;
            }
          },
        );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('flutter.baseflow.com/permissions/methods'),
          null,
        );
  });

  test("Android initial interface", () {
    // ignore: unused_local_variable
    ContactsPermissionPlugin contactsPermissionPlugin =
        ContactsPermissionPlugin();

    expect(
      ContactsPermissionPlatformInterface.instance,
      isInstanceOf<ContactsPermissionAndroidPlugin>(),
    );
  });

  test(
    'Android hasContactsPermission returns true when permission is granted',
    () async {
      final hasPermission = await contactsPermissionPlugin
          .hasContactsPermission();
      expect(hasPermission, isTrue);

      final requestPermission = await contactsPermissionPlugin
          .requestContactsPermission();
      expect(requestPermission, true);
    },
  );

  test(
    'Android requestcontactsPermission returns true and calls onPermissionDenied when permission is denied',
    () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('flutter.baseflow.com/permissions/methods'),
            (MethodCall methodCall) async {
              switch (methodCall.method) {
                case 'requestPermissions':
                  return {
                    Permission.contacts.value: 0,
                  }; // PermissionStatus.denied
                default:
                  return null;
              }
            },
          );

      var onPermissionDeniedCalled = false;
      final granted = await contactsPermissionPlugin.requestContactsPermission(
        onPermissionDenied: () {
          onPermissionDeniedCalled = true;
        },
      );

      expect(granted, isFalse);
      expect(onPermissionDeniedCalled, isTrue);
    },
  );
}
