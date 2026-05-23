import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/screen/window_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:http/http.dart' as http;

Future<void> showMdView(BuildContext context, String mdFileUrl) async {
  var response = await http.get(Uri.parse(mdFileUrl));
  if (!context.mounted) {
    return;
  }
  await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        contentPadding: EdgeInsets.all(0),
        content: SizedBox(
          width: WindowSize.screenWidth!,
          height: WindowSize.screenHeight! * 0.8,
          child: Markdown(data: response.body),
        ),
        actions: <Widget>[
          TextButton(
            child: Text(L10n.of(context)!.close),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
