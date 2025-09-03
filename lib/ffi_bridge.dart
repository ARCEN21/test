import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';

// --- C Function Signatures ---
typedef HelloWorldFunc = Pointer<Utf8> Function();
typedef SetHackFunc = void Function(bool);
typedef GetGameValuesFunc = GameValues Function();

// --- Dart Function Signatures ---
typedef HelloWorld = Pointer<Utf8> Function();
typedef SetHack = void Function(bool);
typedef GetGameValues = GameValues Function();

final class GameValues extends Struct {
  @Int32()
  external int health;

  @Int32()
  external int coins;

  @Double()
  external double speed;

  @Int32()
  external int energy;

  @Int32()
  external int xp;

  @Int32()
  external int unlockedLevels;

  @Int32()
  external int skillCooldown;

  @Int32()
  external int diamonds;
}

class FFIBridge {
  static final FFIBridge _instance = FFIBridge._internal();
  factory FFIBridge() => _instance;
  FFIBridge._internal();

  late DynamicLibrary _nativeLib;

  // --- Functions ---
  late SetHack setGodMode;
  late SetHack setInfiniteCoins;
  late SetHack setMaxSpeed;
  late SetHack setUnlimitedEnergy;
  late SetHack setInstantXp;
  late SetHack unlockAllLevels;
  late SetHack setNoCooldown;
  late SetHack setInfiniteDiamonds;
  late GetGameValues getGameValues;

  void initialize() {
    _nativeLib = Platform.isAndroid
        ? DynamicLibrary.open('libnative_engine.so')
        : DynamicLibrary.process();

    setGodMode = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('set_god_mode')
        .asFunction();
    setInfiniteCoins = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('set_infinite_coins')
        .asFunction();
    setMaxSpeed = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('set_max_speed')
        .asFunction();
    setUnlimitedEnergy = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('set_unlimited_energy')
        .asFunction();
    setInstantXp = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('set_instant_xp')
        .asFunction();
    unlockAllLevels = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('unlock_all_levels')
        .asFunction();
    setNoCooldown = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('set_no_cooldown')
        .asFunction();
    setInfiniteDiamonds = _nativeLib
        .lookup<NativeFunction<Void Function(Bool)>>('set_infinite_diamonds')
        .asFunction();
    getGameValues = _nativeLib
        .lookup<NativeFunction<GetGameValuesFunc>>('get_game_values')
        .asFunction();
  }
}
