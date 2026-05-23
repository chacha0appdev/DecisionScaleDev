import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/service/locales_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Future<Locale?> showSelectLanguageDialog(
  BuildContext context,
  Locale currentLocale,
) async {
  var supportedLanguages = LocalesService.getSupportedLanguages(context);
  var scrollController = FixedExtentScrollController(
    initialItem: LocalesService.supportedLocales.indexOf(currentLocale),
  );

  var result = await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(L10n.of(context)!.selectLanguage_message),
            SizedBox(
              height: 100,
              child: Center(
                child: CupertinoPicker(
                  itemExtent: 30,
                  useMagnifier: true,
                  scrollController: scrollController,
                  onSelectedItemChanged: (value) {},
                  children: supportedLanguages.map((la) => Text(la)).toList(),
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            child: Text(L10n.of(context)!.cancel),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          TextButton(
            child: Text(L10n.of(context)!.ok),
            onPressed: () {
              Navigator.of(context).pop(
                LocalesService.supportedLocales.elementAt(
                  scrollController.selectedItem,
                ),
              );
            },
          ),
        ],
      );
    },
  );

  return result as Locale?;
}
