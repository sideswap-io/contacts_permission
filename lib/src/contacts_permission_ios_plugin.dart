import 'package:contacts_permission/src/contacts_permission_logger.dart';
import 'package:contacts_permission/src/contacts_permission_platform_interface.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactsPermissioniOSPlugin extends ContactsPermissionPlatformInterface {
  Future<bool> _hasPermission(Permission permission) {
    return permission.isGranted;
  }

  Future<bool> _requestPermission({
    List<Permission> permissions = const [],
  }) async {
    final statuses = await permissions.request();

    for (final key in statuses.keys) {
      if (statuses[key] != PermissionStatus.granted) {
        logger.w('${key.toString()}: ${statuses[key]}');
        return false;
      }
    }

    return true;
  }

  @override
  Future<bool> hasContactsPermission() {
    return _hasPermission(Permission.contacts);
  }

  @override
  Future<bool> requestContactsPermission({Function? onPermissionDenied}) async {
    final granted = await _requestPermission(
      permissions: [Permission.contacts],
    );
    if (!granted && onPermissionDenied != null) {
      onPermissionDenied();
    }

    return granted;
  }
}
