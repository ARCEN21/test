import 'package:flutter/material.dart';
import 'ffi_bridge.dart';

class HacksProvider with ChangeNotifier {
  final FFIBridge _ffiBridge = FFIBridge();
  GameValues? _gameValues;

  GameValues? get gameValues => _gameValues;

  HacksProvider() {
    _ffiBridge.initialize();
    _updateValues();
  }

  void _updateValues() {
    _gameValues = _ffiBridge.getGameValues();
    notifyListeners();
  }

  void setGodMode(bool enabled) {
    _ffiBridge.setGodMode(enabled);
    _updateValues();
  }

  void setInfiniteCoins(bool enabled) {
    _ffiBridge.setInfiniteCoins(enabled);
    _updateValues();
  }

  void setMaxSpeed(bool enabled) {
    _ffiBridge.setMaxSpeed(enabled);
    _updateValues();
  }

  void setUnlimitedEnergy(bool enabled) {
    _ffiBridge.setUnlimitedEnergy(enabled);
    _updateValues();
  }

  void setInstantXp(bool enabled) {
    _ffiBridge.setInstantXp(enabled);
    _updateValues();
  }

  void unlockAllLevels(bool enabled) {
    _ffiBridge.unlockAllLevels(enabled);
    _updateValues();
  }

  void setNoCooldown(bool enabled) {
    _ffiBridge.setNoCooldown(enabled);
    _updateValues();
  }

  void setInfiniteDiamonds(bool enabled) {
    _ffiBridge.setInfiniteDiamonds(enabled);
    _updateValues();
  }
}
