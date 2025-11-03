// import 'package:flutter_test/flutter_test.dart';
// import 'package:pmfdemo/pmfdemo.dart';
// import 'package:pmfdemo/pmfdemo_platform_interface.dart';
// import 'package:pmfdemo/pmfdemo_method_channel.dart';
// import 'package:plugin_platform_interface/plugin_platform_interface.dart';
//
// class MockPmfdemoPlatform
//     with MockPlatformInterfaceMixin
//     implements PmfdemoPlatform {
//
//   @override
//   Future<String?> getPlatformVersion() => Future.value('42');
// }
//
// void main() {
//   final PmfdemoPlatform initialPlatform = PmfdemoPlatform.instance;
//
//   test('$MethodChannelPmfdemo is the default instance', () {
//     expect(initialPlatform, isInstanceOf<MethodChannelPmfdemo>());
//   });
//
//   test('getPlatformVersion', () async {
//     Pmfdemo pmfdemoPlugin = Pmfdemo();
//     MockPmfdemoPlatform fakePlatform = MockPmfdemoPlatform();
//     PmfdemoPlatform.instance = fakePlatform;
//
//     expect(await pmfdemoPlugin.getPlatformVersion(), '42');
//   });
// }
