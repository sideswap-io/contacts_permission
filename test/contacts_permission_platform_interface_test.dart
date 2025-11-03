import 'package:contacts_permission/contacts_permission.dart';
import 'package:contacts_permission/src/contacts_permission_android_plugin.dart';
import 'package:contacts_permission/src/contacts_permission_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockContactsPermissionPlatformInterface extends Mock
    with MockPlatformInterfaceMixin
    implements ContactsPermissionPlatformInterface {}

class ImplementsContactsPermissionPlatformInterface
    implements ContactsPermissionPlatformInterface {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class ExtendsContactsPermissionPlatformInterface
    extends ContactsPermissionPlatformInterface {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    ContactsPermissionPlatformInterface.instance =
        ContactsPermissionAndroidPlugin();
  });

  tearDown(() {
    // reset the instance to avoid side effects in other tests
    ContactsPermissionPlatformInterface.instance =
        ContactsPermissionAndroidPlugin();
  });

  group("ContactsPermissionPlatformInterface", () {
    test("default instance", () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      // ignore: unused_local_variable
      ContactsPermissionPlugin contactsPermissionPlugin =
          ContactsPermissionPlugin();

      expect(
        ContactsPermissionPlatformInterface.instance,
        isA<ContactsPermissionAndroidPlugin>(),
      );
    });

    test('Cannot be implemented with `implements`', () {
      expect(() {
        ContactsPermissionPlatformInterface.instance =
            ImplementsContactsPermissionPlatformInterface();
      }, throwsA(anything));
    });

    test('Can be extended with `extend`', () {
      ContactsPermissionPlatformInterface.instance =
          ExtendsContactsPermissionPlatformInterface();
    });

    test('Can be mocked with `implements`', () {
      final mock = MockContactsPermissionPlatformInterface();
      ContactsPermissionPlatformInterface.instance = mock;
    });

    test(
      'Default implementation of hasContactsPermission should throw unimplemented error',
      () {
        final interface = ExtendsContactsPermissionPlatformInterface();

        expect(() async {
          await interface.hasContactsPermission();
        }, throwsUnimplementedError);
      },
    );

    test(
      'Default implementation of requestcontactsPermission should throw unimplemented error',
      () {
        final interface = ExtendsContactsPermissionPlatformInterface();

        expect(() async {
          await interface.requestContactsPermission();
        }, throwsUnimplementedError);
      },
    );

    test("MockContactsPermissionPlatformInterface functions", () async {
      final fakePlatform = MockContactsPermissionPlatformInterface();

      when(
        fakePlatform.hasContactsPermission,
      ).thenAnswer((_) => Future.value(true));
      when(
        fakePlatform.requestContactsPermission,
      ).thenAnswer((_) => Future.value(true));

      final hasContactsPermission = await fakePlatform.hasContactsPermission();
      verify(fakePlatform.hasContactsPermission).called(1);
      expect(hasContactsPermission, true);

      final requestContactsPermission = await fakePlatform
          .requestContactsPermission();
      verify(fakePlatform.requestContactsPermission).called(1);
      expect(requestContactsPermission, true);
    });

    test("ContactsPermissionPlugin functions", () async {
      final fakePlatform = MockContactsPermissionPlatformInterface();

      ContactsPermissionPlugin contactsPermissionPlugin =
          ContactsPermissionPlugin();
      ContactsPermissionPlatformInterface.instance = fakePlatform;
      when(
        fakePlatform.hasContactsPermission,
      ).thenAnswer((_) => Future.value(true));
      when(
        fakePlatform.requestContactsPermission,
      ).thenAnswer((_) => Future.value(true));

      final hasContactsPermission = await contactsPermissionPlugin
          .hasContactsPermission();
      verify(fakePlatform.hasContactsPermission).called(1);
      expect(hasContactsPermission, true);

      final requestContactsPermission = await contactsPermissionPlugin
          .requestContactsPermission();
      verify(fakePlatform.requestContactsPermission).called(1);
      expect(requestContactsPermission, true);
    });
  });
}
