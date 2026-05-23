import 'dart:math';

import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/screen/dialog/md_view_dialog.dart';
import 'package:decision_scale/screen/window_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:http/http.dart' as http;

Future<bool> showHint(
  BuildContext context,
  String hintBaseUrl,
  List<String> paths,
  Function(String href) onTapLink,
) async {
  List<Uri> urls = paths.map((path) => Uri.parse('$hintBaseUrl$path')).toList();

  // ヒントの末尾には必ずアプリについてのMDファイルを表示する。
  urls.add(Uri.parse(L10n.of(context)!.about_url));

  List<Widget> children = [];
  for (var url in urls) {
    if (url.path.endsWith('.md')) {
      // MDファイルの場合
      var response = await http.get(url);
      children.add(
        Center(
          child: Markdown(
            data: response.body,
            onTapLink: (text, href, title) async {
              switch (href) {
                case './userAgreement':
                  // 利用規約
                  await showMdView(context, L10n.of(context)!.ua_url);
                  break;
                case './privacyPolicy':
                  // プライバシーポリシー
                  await showMdView(context, L10n.of(context)!.pp_url);
                  break;
                default:
                  onTapLink(href!);
              }
            },
          ),
        ),
      );
    } else {
      // MDファイル以外は画像ファイルと見做す
      children.add(Image.network(url.toString(), fit: BoxFit.fitWidth));
    }
  }

  // 画面サイズに合わせてヒント画面サイズを設定
  var boxSize =
      min(WindowSize.screenWidth ?? 300, WindowSize.screenHeight ?? 300) * 0.9;
  if (!context.mounted) {
    return false;
  }
  final result = await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        contentPadding: EdgeInsets.all(0),
        content: Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: Colors.cyan[50],
            borderRadius: BorderRadius.all(Radius.circular(20)),
            border: BoxBorder.all(color: Colors.blue, width: 5),
          ),
          child: HintScreen(children: children),
        ),
      );
    },
  );

  return (result ?? false) as bool;
}

// ヒントのメイン画面
class HintScreen extends StatefulWidget {
  final List<Widget> children;

  const HintScreen({super.key, required this.children});

  @override
  State<HintScreen> createState() => _HintState();
}

class _HintState extends State<HintScreen> {
  var currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView(
          children: widget.children,
          onPageChanged: (value) {
            setState(() {
              currentIndex = value;
            });
          },
        ),
        Align(
          alignment: Alignment.bottomCenter, // 相対的な表示位置を決める。
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.children.length, (index) {
              return Container(
                margin: const EdgeInsets.all(4),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: index == currentIndex
                      ? Theme.of(context).colorScheme.primary
                      : null,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
