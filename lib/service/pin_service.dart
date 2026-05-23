import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:cryptography/helpers.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PinService {
  late FlutterSecureStorage secStorage;

  PinService() {
    secStorage = FlutterSecureStorage();
  }

  // PINコード登録ずみか
  Future<bool> hasPinCode() async {
    var pinHash = await secStorage.read(key: 'pinHash');
    return pinHash != null;
  }

  /// PINコードが登録済みならコード長を返却する
  Future<int> getPinCodeLength() async {
    var pinLengthStr = await secStorage.read(key: 'pinLength');
    int? pinLength;
    if (pinLengthStr != null) {
      pinLength = int.parse(pinLengthStr);
    }
    return pinLength ?? 4;
  }

  /// PINコードの登録
  Future<void> registerPinCode(String pinCode) async {
    // ハッシュ化用のSaltを生成
    final nonce = randomBytes(16);
    var pinSalt = base64.encode(nonce);
    // ピンコードをハッシュ化
    var pinHash = await _getPinHash(pinCode, pinSalt);
    var pinLength = pinCode.length;

    // ハッシュ値とSalt、ピンコード長を登録
    await secStorage.write(key: 'pinHash', value: pinHash);
    await secStorage.write(key: 'pinSalt', value: pinSalt);
    await secStorage.write(key: 'pinLength', value: pinLength.toString());
  }

  /// PINコードの削除
  Future<void> deletePinCode() async {
    await secStorage.delete(key: 'pinHash');
    await secStorage.delete(key: 'pinSalt');
    await secStorage.delete(key: 'pinLength');
  }

  /// ピンコードの検証
  Future<bool> verifyPinCode(String pinCode) async {
    var pinHash = await secStorage.read(key: 'pinHash');
    var pinSalt = await secStorage.read(key: 'pinSalt');

    var targetHash = await _getPinHash(pinCode, pinSalt!);
    return targetHash == pinHash;
  }

  // ピンコードのハッシュ化
  Future<String> _getPinHash(String pinCode, String salt) async {
    final algorithm = Argon2id(
      parallelism: 1,
      memory: 100000, // 100 000 x 1kB block = 100 MB
      iterations: 1,
      hashLength: 32,
    );
    final nonce = base64.decode(salt);
    final newSecretKey = await algorithm.deriveKey(
      secretKey: SecretKey(utf8.encode(pinCode)),
      nonce: nonce,
    );
    final newSecretKeyBytes = await newSecretKey.extractBytes();

    return base64.encode(newSecretKeyBytes);
  }
}
