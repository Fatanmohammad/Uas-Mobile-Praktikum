// lib/services/stub_sqflite.dart
// Stub untuk web — sqflite tidak tersedia di browser

class Database {}

class Sqflite {
  static int? firstIntValue(List<Map<String, Object?>> list) => null;
}

Future<String> getDatabasesPath() async => '';
Future<Database> openDatabase(String path,
    {int? version, Function? onCreate}) async => Database();
