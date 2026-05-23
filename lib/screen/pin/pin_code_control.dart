import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:decision_scale/screen/dialog/confirm_dialog.dart';
import 'package:decision_scale/screen/dialog/ok_cancel_dialog.dart';
import 'package:decision_scale/screen/dialog/pin_modal.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:decision_scale/service/pin_service.dart';
import 'package:flutter/material.dart';

/// PINコード系コントローラ
class PinCodeControl {
  final BuildContext context;
  late PinService _pinService;

  PinCodeControl({required this.context}) {
    _pinService = PinService();
  }

  /// PIN検証
  Future<bool> verifyPinCode(BuildContext context) async {
    var hasPinCode = await _pinService.hasPinCode();
    var verified = false;
    // PINコード未登録時、新規登録を促す
    if (!hasPinCode) {
      // 新規登録するかどうかの確認ダイアログ
      if (context.mounted) {
        var result = await showOkCancelDialog(
          context,
          L10n.of(context)!.pin_require_message,
        );
        if (!result) {
          return false;
        }
      }
      verified = await registerPinCodeProcess();
    }
    // PINコード登録済みなら検証
    else {
      verified = await _verifyPinCodeProcess();
    }

    return verified;
  }

  /// PINコード変更
  Future<void> changePinCode(BuildContext context) async {
    var hasPinCode = await _pinService.hasPinCode();
    // PINコード未登録時、何もせずに新規登録を促す
    if (!hasPinCode) {
      await registerPinCodeProcess();
    }
    // PINコード登録済みなら検証し、検証OKならPINコードの再登録を促す
    else {
      var verified = await _verifyPinCodeProcess();
      if (verified) {
        await registerPinCodeProcess();
      }
    }
  }

  /// 鍵設定OFF
  Future<void> offPinCode() async {
    // PINコード削除
    await _pinService.deletePinCode();
  }

  /// PINコード削除
  Future<void> deletePinCode(
    BuildContext context,
    ConsiderItemService considerItemService,
  ) async {
    var hasPinCode = await _pinService.hasPinCode();
    // PINコードの登録がある場合のみ実施
    if (hasPinCode) {
      // 本当に削除するかどうかの確認ダイアログ
      if (context.mounted) {
        var result = await showOkCancelDialog(
          context,
          L10n.of(context)!.pin_delete_confirm,
        );
        if (!result) {
          return;
        }
      }
      // PINコード削除
      await _pinService.deletePinCode();
      // 考慮項目を全削除
      await considerItemService.database.deleteAllConsiderItems();
      await considerItemService.database.deleteAllConsiderReasons();
      // 通知の全キャンセル
      await considerItemService.cancelAllNotification();

      await considerItemService.init();

      // 各削除の確認ダイアログ表示
      if (context.mounted) {
        await showConfirmDialog(context, L10n.of(context)!.pin_delete_complete);
      }

      // 鍵設定を解除
      PreferenceUtil.appInfo!.needPinLock = false;
      PreferenceUtil.saveApplicationInfo();
    }
  }

  // PINコードの登録処理
  Future<bool> registerPinCodeProcess() async {
    var verified = false;
    final validateErrorMessage = L10n.of(context)!.pin_confirm_error;
    String? errorMessage;

    while (!verified) {
      var pinCodeLength = 4;
      // 登録PINコード入力
      var newPinCode = await _showPinModal(
        PinMode.register,
        pinCodeLength,
        errorMessage,
      );
      if (newPinCode == null) {
        return false;
      }

      pinCodeLength = newPinCode.length;
      // 確認用PINコード入力
      var confirmPinCode = await _showPinModal(
        PinMode.confirm,
        pinCodeLength,
        '',
      );
      if (confirmPinCode == null) {
        return false;
      }

      // 新規PINコードと確認用PINコードが一致する場合は、登録
      if (newPinCode == confirmPinCode) {
        await _pinService.registerPinCode(newPinCode);
        verified = true;
      } else {
        if (context.mounted) {
          errorMessage = validateErrorMessage;
        }
      }
    }

    return true;
  }

  /// ピンコード認証処理
  Future<bool> _verifyPinCodeProcess() async {
    var verified = false;
    final validateErrorMessage = L10n.of(context)!.pin_verify_error;
    String? errorMessage;

    // ピンコード長を取得
    var pinCodeLength = await _pinService.getPinCodeLength();
    while (!verified) {
      String? pinCode = await _showPinModal(
        PinMode.verify,
        pinCodeLength,
        errorMessage,
      );
      if (pinCode == null) {
        return false;
      } else if (await _pinService.verifyPinCode(pinCode)) {
        verified = true;
      } else {
        if (context.mounted) {
          errorMessage = validateErrorMessage;
        }
      }
    }

    return true;
  }

  /// PIN入力モーダル表示
  Future<String?> _showPinModal(
    PinMode pinMode,
    int pinCodeLength,
    String? errorMessage,
  ) async {
    return await showPinModal(
      pinMode: pinMode,
      pinCodeLength: pinCodeLength,
      errorMessage: errorMessage,
      context: context,
    );
  }
}
