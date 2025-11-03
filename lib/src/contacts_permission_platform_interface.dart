import 'package:plugin_platform_interface/plugin_platform_interface.dart';

abstract class ContactsPermissionPlatformInterface extends PlatformInterface {
  /// Constructs a ContactsPermissionPlatform.
  ContactsPermissionPlatformInterface() : super(token: _token);

  static final Object _token = Object();

  static late ContactsPermissionPlatformInterface _instance;

  /// The default instance of [ContactsPermissionPlatformInterface] to use.
  static ContactsPermissionPlatformInterface get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ContactsPermissionPlatformInterface] when
  /// they register themselves.
  static set instance(ContactsPermissionPlatformInterface instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<bool> hasContactsPermission() {
    throw UnimplementedError(
      'hasContactsPermission() has not been implemented',
    );
  }

  Future<bool> requestContactsPermission() {
    throw UnimplementedError(
      'requestContactsPermission() has not been implemented',
    );
  }
}
