import 'package:contacts_permission/src/contacts_permission_platform_interface.dart';

class ContactsPermissionDesktopPlugin
    extends ContactsPermissionPlatformInterface {
  @override
  Future<bool> hasContactsPermission() async {
    return true;
  }

  @override
  Future<bool> requestContactsPermission({Function? onPermissionDenied}) async {
    return true;
  }
}
