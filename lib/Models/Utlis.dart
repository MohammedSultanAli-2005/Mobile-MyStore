import 'package:flutter/material.dart';

class DeviceDescription {
  final IconData icon;
  const DeviceDescription({required this.icon});
}

enum DeviceType { mobile, tablet, laptop }

class Utils {
  static const int mobileMaxWidth = 480;
  static const int tabletMaxWidth = 768;
  static const int laptopMaxWidth = 1024;

  static Map<DeviceType, DeviceDescription> deviceTypes = {
    DeviceType.mobile: DeviceDescription(icon: Icons.phone_iphone),
    DeviceType.tablet: DeviceDescription(icon: Icons.tablet_mac),
    DeviceType.laptop: DeviceDescription(icon: Icons.laptop_mac),
  };
  static DeviceType getDeviceType(BuildContext context) {
    MediaQueryData data = MediaQuery.of(context);

    // default value is mobile
    DeviceType bk = DeviceType.mobile;

    if (data.size.width > Utils.mobileMaxWidth &&
        data.size.width <= Utils.tabletMaxWidth) {
      bk = DeviceType.tablet;
    } else if (data.size.width > Utils.tabletMaxWidth) {
      bk = DeviceType.laptop;
    }

    return bk;
  }
}
