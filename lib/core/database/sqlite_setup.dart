import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:sqlite3/open.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

/// 🗄️ Inicialização nativa do SQLite (Android / iOS / Desktop)
void setupSqlite() {
  if (!kIsWeb && Platform.isAndroid) {
    open.overrideFor(OperatingSystem.android, open.openDynamicLibrary);
  }
}
