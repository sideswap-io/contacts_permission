import 'package:contacts_permission/src/contacts_permission_android_plugin.dart';
import 'package:contacts_permission/src/contacts_permission_desktop_plugin.dart';
import 'package:contacts_permission/src/contacts_permission_ios_plugin.dart';
import 'package:contacts_permission/src/contacts_permission_platform_interface.dart';
import 'package:flutter/foundation.dart';

class ContactsPermissionPlugin {
  ContactsPermissionPlugin._() {
    (switch (defaultTargetPlatform) {
      TargetPlatform.android => () {
        ContactsPermissionPlatformInterface.instance =
            ContactsPermissionAndroidPlugin();
      }(),
      TargetPlatform.iOS => () {
        ContactsPermissionPlatformInterface.instance =
            ContactsPermissioniOSPlugin();
      }(),
      _ => () {
        ContactsPermissionPlatformInterface.instance =
            ContactsPermissionDesktopPlugin();
      }(),
    });
  }

  static final ContactsPermissionPlugin _instance =
      ContactsPermissionPlugin._();

  factory ContactsPermissionPlugin() {
    return _instance;
  }

  Future<bool> hasContactsPermission() {
    return ContactsPermissionPlatformInterface.instance.hasContactsPermission();
  }

  Future<bool> requestContactsPermission() {
    return ContactsPermissionPlatformInterface.instance
        .requestContactsPermission();
  }
}
