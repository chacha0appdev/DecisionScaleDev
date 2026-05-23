import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:flutter/material.dart';

Future<bool> showOkCancelDialog(BuildContext context, String message) async {
  final result = await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        content: Text(message),
        actions: <Widget>[
          TextButton(
            child: Text(L10n.of(context)!.cancel),
            onPressed: () {
              Navigator.of(context).pop(false);
            },
          ),
          TextButton(
            child: Text(L10n.of(context)!.ok),
            onPressed: () {
              Navigator.of(context).pop(true);
            },
          ),
        ],
      );
    },
  );

  return (result ?? false) as bool;
}
