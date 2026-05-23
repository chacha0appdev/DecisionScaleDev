// 鍵解除PIN用モーダル

import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

Future<String?> showPinModal({
  required PinMode pinMode,
  int? pinCodeLength,
  required String? errorMessage,
  required BuildContext context,
}) async {
  BuildContext? modalContext;

  // モーダルを開く
  var result = await showModalBottomSheet<String?>(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (subContext) {
      modalContext = subContext;
      return ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height - 100,
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Padding(
            padding: EdgeInsets.only(
              top: 10,
              right: 50,
              bottom: MediaQuery.of(subContext).viewInsets.bottom,
              left: 50,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 10, bottom: 20),
                  child: Center(
                    child: Text(
                      L10n.of(context)!.pin_input_title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                PinScreen(
                  pinMode: pinMode,
                  pinLength: pinCodeLength,
                  errorMessage: errorMessage ?? '',
                  // ピンコード入力完了
                  completed: (String pinCode) async {
                    Navigator.of(subContext).pop(pinCode);
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
  // モーダルが完全に閉じるまで待つ（フォーカスがiPad等で次のPINモーダルに移らない等の不具合がある。）
  var timeout = 10;
  while (0 < timeout) {
    if (!modalContext!.mounted) timeout = 0;
    await Future.delayed(Duration(milliseconds: 300));
    timeout--;
  }

  // 上記タイムアウト回数を超えてもモーダルが完全に閉じない場合はNULLを返す。
  return modalContext!.mounted ? null : result;
}

// PIN入力のメイン画面
class PinScreen extends StatefulWidget {
  final void Function(String pinCode) completed;
  final PinMode pinMode;
  final int? pinLength;
  final String errorMessage;

  const PinScreen({
    super.key,
    required this.pinMode,
    this.pinLength,
    required this.completed,
    required this.errorMessage,
  });

  @override
  State<PinScreen> createState() => _PinState();
}

class _PinState extends State<PinScreen> {
  final _textEditingController = TextEditingController();
  int? _pinLength;

  @override
  void initState() {
    if (widget.pinLength != null) {
      _pinLength = widget.pinLength;
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        Text(_getTitle()),
        Pinput(
          controller: _textEditingController,
          autofocus: true,
          length: _pinLength ?? 4,
          onCompleted: widget.completed,
        ),
        Text(widget.errorMessage, style: TextStyle(color: Colors.red)),
        // PIN登録モードの場合のみ、PIN桁数の選択を表示
        Visibility(
          visible: widget.pinMode == PinMode.register,
          child: RadioGroup<int>(
            groupValue: _pinLength,
            onChanged: (value) {
              setState(() {
                _pinLength = value;
              });
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(L10n.of(context)!.pin_length),
                Expanded(
                  child: RadioListTile(title: const Text('4'), value: 4),
                ),
                Expanded(
                  child: RadioListTile(title: const Text('6'), value: 6),
                ),
                Expanded(
                  child: RadioListTile(title: const Text('8'), value: 8),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 50),
      ],
    );
  }

  String _getTitle() {
    var title = '';
    switch (widget.pinMode) {
      case PinMode.verify:
        title = L10n.of(context)!.pin_verify_title;
        break;
      case PinMode.register:
        title = L10n.of(context)!.pin_register_title;
        break;
      case PinMode.confirm:
        title = L10n.of(context)!.pin_confirm_title;
        break;
    }

    return title;
  }
}

/// PIN画面モード
enum PinMode {
  /// 認証
  verify,

  /// コード登録
  register,

  /// コード確認
  confirm,
}
