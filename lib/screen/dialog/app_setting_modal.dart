import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:decision_scale/screen/dialog/ok_cancel_dialog.dart';
import 'package:decision_scale/screen/dialog/select_language_dialog.dart';
import 'package:decision_scale/screen/pin/pin_code_control.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:decision_scale/service/locales_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// アプリ設定用モーダル
Future showAppSettingModal({
  required BuildContext context,
  required LocalesService localeService,
  required ConsiderItemService considerItemService,
  required Function onChanged,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(top: 10, right: 50, bottom: 30, left: 50),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppSettingScreen(
              localeService: localeService,
              considerItemService: considerItemService,
              onChanged: onChanged,
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(L10n.of(context)!.close),
            ),
          ],
        ),
      );
    },
  );
}

class AppSettingScreen extends StatefulWidget {
  final LocalesService localeService;
  final ConsiderItemService considerItemService;
  final Function onChanged;

  const AppSettingScreen({
    super.key,
    required this.localeService,
    required this.considerItemService,
    required this.onChanged,
  });

  @override
  State<AppSettingScreen> createState() => _AppSettingState();
}

class _AppSettingState extends State<AppSettingScreen> {
  final _textController = TextEditingController();
  bool _needPinLock = false;

  @override
  void initState() {
    // PIN設定の初期値取得
    _needPinLock = PreferenceUtil.appInfo!.needPinLock;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Table(
      children: [
        // 言語選択
        _createLanguageSetting(context),
        // 通知設定
        _createNotificationSetting(context),
        // PINロック設定
        _createPinLockSetting(context),
      ],
    );
  }

  /// 言語設定
  TableRow _createLanguageSetting(BuildContext context) {
    _textController.text = widget.localeService.getLanguageText(context);

    return TableRow(
      children: [
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(L10n.of(context)!.language_title),
        ),
        TextField(
          controller: _textController,
          readOnly: true,
          textAlign: TextAlign.center,
          onTap: () async {
            var selectedLocale = await showSelectLanguageDialog(
              context,
              widget.localeService.applyLocale!,
            );
            if (selectedLocale != null) {
              var language = selectedLocale.languageCode;
              if (selectedLocale.countryCode != null) {
                language += '_${selectedLocale.countryCode}';
              }
              await widget.localeService.saveLanguage(language);
              widget.onChanged();
            }
          },
        ),
      ],
    );
  }

  /// 通知設定
  TableRow _createNotificationSetting(BuildContext context) {
    var selections = [false, false];
    selections[PreferenceUtil.appInfo!.isNotification ? 0 : 1] = true;

    return TableRow(
      children: [
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(L10n.of(context)!.notification_setting),
        ),
        Align(
          alignment: AlignmentGeometry.center,
          child: ToggleButtons(
            isSelected: selections,
            fillColor: Theme.of(context).colorScheme.primaryContainer,
            onPressed: (index) async {
              var isNotification = index == 0;
              if (PreferenceUtil.appInfo!.isNotification == isNotification) {
                return;
              }
              // 通知設定変更の確認
              var onOrOff = index == 0
                  ? L10n.of(context)!.on
                  : L10n.of(context)!.off;
              var result = await showOkCancelDialog(
                context,
                L10n.of(context)!.notification_setting_confirm(onOrOff),
              );
              if (result) {
                // アプリ設定に保存
                PreferenceUtil.appInfo!.isNotification = isNotification;
                await PreferenceUtil.saveApplicationInfo();
                // 通知設定変更
                await _setNotificationSetting(isNotification);
                setState(() {});
              }
            },
            children: [Text(L10n.of(context)!.on), Text(L10n.of(context)!.off)],
          ),
        ),
      ],
    );
  }

  /// PINロック設定
  TableRow _createPinLockSetting(BuildContext context) {
    return TableRow(
      children: [
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Text(L10n.of(context)!.title_pin_lock),
        ),
        CupertinoSwitch(
          value: _needPinLock,
          onChanged: (value) async {
            var pinController = PinCodeControl(context: context);
            if (value) {
              // 鍵設定ありに変更時
              var result = await pinController.registerPinCodeProcess();
              if (!result) return;
            } else {
              // 鍵設定なしに変更時
              await pinController.offPinCode();
            }
            PreferenceUtil.appInfo!.needPinLock = value;
            await PreferenceUtil.saveApplicationInfo();

            setState(() {
              _needPinLock = value;
            });
          },
        ),
      ],
    );
  }

  /// 通知設定の変更
  Future<void> _setNotificationSetting(bool isOn) async {
    if (isOn) {
      // ONの場合、通知の再設定
      await widget.considerItemService.resetNotification();
    } else {
      // OFFの場合、通知の全キャンセル
      await widget.considerItemService.cancelAllNotification();
    }
  }
}
