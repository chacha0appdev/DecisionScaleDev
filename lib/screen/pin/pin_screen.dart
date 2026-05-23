import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:decision_scale/screen/pin/pin_code_control.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:decision_scale/service/pin_service.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class PinScreen extends StatefulWidget {
  final ConsiderItemService considerItemService;
  final Function() onSuccess;
  const PinScreen({
    super.key,
    required this.considerItemService,
    required this.onSuccess,
  });

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _textEditingController = TextEditingController();
  late PinService _pinService;
  int? _pinLength;
  String? _validateErrorMessage;
  final _focusNode = FocusNode();

  @override
  void initState() {
    _pinService = PinService();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _pinLength = await _pinService.getPinCodeLength();
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PreferenceUtil.themeColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            Text(
              L10n.of(context)!.pin_verify_title,
              style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
            ),
            Pinput(
              controller: _textEditingController,
              focusNode: _focusNode,
              autofocus: true,
              length: _pinLength ?? 4,
              onCompleted: (pinCode) async {
                if (await _pinService.verifyPinCode(pinCode)) {
                  // PINコード検証に成功した場合
                  widget.onSuccess();
                } else {
                  // PINコード検証に失敗した場合
                  if (context.mounted) {
                    _validateErrorMessage = L10n.of(context)!.pin_verify_error;
                    _textEditingController.clear();
                    _focusNode.requestFocus();
                  }
                  setState(() {});
                }
              },
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: TextButton(
                onPressed: () async {
                  final pinControl = PinCodeControl(context: context);
                  await pinControl.deletePinCode(
                    context,
                    widget.considerItemService,
                  );
                  if (!PreferenceUtil.appInfo!.needPinLock) {
                    // 鍵設定が解除されている場合
                    widget.onSuccess();
                  }
                },
                child: Text(
                  L10n.of(context)!.forgot_pin_title,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
            if (_validateErrorMessage != null)
              Text(_validateErrorMessage!, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
