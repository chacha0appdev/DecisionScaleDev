import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/app_database.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:decision_scale/screen/pin/pin_screen.dart';
import 'package:decision_scale/screen/top/top_screen.dart';
import 'package:decision_scale/screen/window_size.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:decision_scale/service/locales_service.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late LocalesService _localeService;
  late AppDatabase _database;
  late ConsiderItemService _considerItemService;
  var _isLock = true;

  @override
  void initState() {
    _localeService = LocalesService();
    _database = AppDatabase();
    _considerItemService = ConsiderItemService(database: _database);
    super.initState();
  }

  Future<void> initApp() async {
    if (PreferenceUtil.appInfo == null) {
      // APP情報を読み込み、PageServiceと言語情報を初期化する
      await PreferenceUtil.init();
      await _considerItemService.init();
      // 鍵設定がない場合
      if (!PreferenceUtil.appInfo!.needPinLock) {
        // ロック解除状態へ
        _isLock = false;
      }
    }
    await _localeService.initLocale();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: initApp(),
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (_isLock) {
            // PIN入力画面へ
            return _createMaterialApp(
              PinScreen(
                considerItemService: _considerItemService,
                onSuccess: () {
                  _isLock = false;
                  setState(() {});
                },
              ),
              _localeService,
            );
          } else {
            // トップ画面へ
            return _createMaterialApp(
              TopScreen(
                database: _database,
                considerItemService: _considerItemService,
                localeService: _localeService,
                onReLoad: () {
                  setState(() {});
                },
              ),
              _localeService,
            );
          }
        } else {
          // loadAppInfo関数によるアプリ情報読み込み中の場合
          return Center(
            child: const Image(image: AssetImage('assets/app_icon.png')),
          );
        }
      },
    );
  }

  MaterialApp _createMaterialApp(Widget body, LocalesService localeService) {
    List<LocalizationsDelegate<dynamic>> localizationsDelegates = [];
    localizationsDelegates.addAll(L10n.localizationsDelegates);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: localizationsDelegates,
      supportedLocales: LocalesService.supportedLocales,
      locale: localeService.applyLocale,
      title: 'Decision Scale',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: PreferenceUtil.themeColor),
      ),
      home: LayoutBuilder(
        builder: (context, constraints) {
          WindowSize.init(constraints);
          return body;
        },
      ),
    );
  }
}
