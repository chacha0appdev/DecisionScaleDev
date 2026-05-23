import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:flutter/material.dart';

Future<void> showConfirmDialog(BuildContext context, String message) async {
  await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        content: Text(message),
        actions: <Widget>[
          TextButton(
            child: Text(L10n.of(context)!.ok),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      );
    },
  );
}
