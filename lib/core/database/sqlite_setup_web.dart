/// 🌐 Inicialização do SQLite na Web
///
/// Na Web, o Drift utiliza `sqlite3.wasm` e `drift_worker.js` (definidos no `DriftWebOptions`).
/// Não é necessário nem suportado carregar bibliotecas nativas `.so` / `dart:ffi`.
void setupSqlite() {
  // No-op na Web
}
