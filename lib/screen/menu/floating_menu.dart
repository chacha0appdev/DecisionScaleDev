import 'package:flutter/material.dart';

class FloatingMenuItem {
  String tagName = '';
  IconData iconData = Icons.flutter_dash;
  Function(BuildContext context, FloatingMenuItem) onEvent = (context, item) {};
  FloatingMenuItem(this.tagName, this.iconData, this.onEvent);
}

class FloatingMenuController with ChangeNotifier {
  final List<FloatingMenuItem> items = [];
  Object? _source;

  // メニュー設定
  void setMenu(Object source, List<FloatingMenuItem> items) {
    if (source == _source) {
      // 設定済みの場合は再設定しない
      return;
    }
    this.items.clear();
    this.items.addAll(items);
  }

  // フローティングメニュー再描画
  void refreshMenu() {
    notifyListeners();
  }
}

class FloatingMenu extends StatelessWidget {
  final FloatingMenuController controller;

  const FloatingMenu({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        var children = controller.items
            .map((item) => _createButton(context, item))
            .toList();

        return Row(
          verticalDirection: VerticalDirection.down,
          mainAxisSize: MainAxisSize.min,

          children: children,
        );
      },
    );
  }

  Widget _createButton(BuildContext context, FloatingMenuItem item) {
    var colorScheme = Theme.of(context).colorScheme;
    return Row(
      verticalDirection: VerticalDirection.down,
      mainAxisSize: MainAxisSize.min,

      children: [
        SizedBox(width: 5),
        FloatingActionButton(
          heroTag: item.tagName,
          onPressed: () => item.onEvent(context, item),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50), //角の丸み
          ),
          backgroundColor: colorScheme.tertiaryContainer.withValues(alpha: 0.9),
          child: Icon(item.iconData, color: colorScheme.onTertiaryContainer),
        ),
      ],
    );
  }
}
