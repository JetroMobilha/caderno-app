import 'dart:ffi';
import 'dart:io';
import 'package:flutter/foundation.dart';

/// 🗄️ Inicialização nativa do SQLite (Android / iOS / Desktop)
///
/// No Android, carrega a biblioteca nativa `libsqlite3.so` empacotada no APK
/// (fornecida pelo `sqlite3_flutter_libs`), disponibilizando todos os símbolos C (FFI)
/// no processo antes do Drift abrir a base de dados.
void setupSqlite() {
  if (!kIsWeb && Platform.isAndroid) {
    try {
      DynamicLibrary.open('libsqlite3.so');
    } catch (_) {}
  }
}
