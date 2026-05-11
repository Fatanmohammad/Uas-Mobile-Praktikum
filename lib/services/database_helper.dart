// lib/services/database_helper.dart
import 'package:flutter/foundation.dart';
import '../models/vape_item.dart';

// sqflite hanya di-import saat bukan web
import 'package:sqflite/sqflite.dart' if (dart.library.html) 'stub_sqflite.dart';
import 'package:path/path.dart' if (dart.library.html) 'stub_path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static dynamic _database;

  static final Map<String, List<Map<String, dynamic>>> _webStorage = {
    'users': [
      {'id': 1, 'username': 'demo', 'password': 'demo'},
    ],
    'journals': [],
  };

  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Future<dynamic> get database async {
    if (kIsWeb) return null;
    if (_database != null) return _database;
    _database = await _initDatabase();
    return _database;
  }

  Future<dynamic> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'EssenceJournalApp.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE users (id INTEGER PRIMARY KEY AUTOINCREMENT, username TEXT, password TEXT)',
        );
        await db.execute(
          'CREATE TABLE journals (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, category TEXT, image_asset TEXT, description TEXT)',
        );
      },
    );
  }

  Future<void> registerUser(String username, String password) async {
    if (kIsWeb) {
      _webStorage['users']!.add({
        'id': _webStorage['users']!.length + 1,
        'username': username,
        'password': password,
      });
      return;
    }
    final db = await database;
    await db.insert('users', {'username': username, 'password': password});
  }

  Future<bool> checkUser(String username, String password) async {
    if (kIsWeb) {
      return (_webStorage['users'] ?? []).any((u) =>
          u['username'] == username && u['password'] == password);
    }
    final db = await database;
    final result = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );
    return result.isNotEmpty;
  }

  Future<void> insertJournal(String name, String category, String imageAsset,
      String description) async {
    if (kIsWeb) {
      _webStorage['journals']!.add({
        'id': _webStorage['journals']!.length + 1,
        'name': name,
        'category': category,
        'image_asset': imageAsset,
        'description': description,
      });
      return;
    }
    final db = await database;
    await db.insert('journals', {
      'name': name,
      'category': category,
      'image_asset': imageAsset,
      'description': description,
    });
  }

  Future<List<VapeItem>> getJournalsByCategory(String category) async {
    if (kIsWeb) {
      final filtered = (_webStorage['journals'] ?? [])
          .where((j) => j['category'] == category)
          .toList();
      return filtered.map((map) => VapeItem.fromMap(map)).toList();
    }
    final db = await database;
    final maps = await db.query(
      'journals',
      where: 'category = ?',
      whereArgs: [category],
    );
    return maps.map<VapeItem>((map) => VapeItem.fromMap(map)).toList();
  }

  Future<bool> isDataEmpty() async {
    if (kIsWeb) return (_webStorage['journals'] ?? []).isEmpty;
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM journals');
    final count = Sqflite.firstIntValue(result) ?? 0;
    return count == 0;
  }

  Future<void> seedInitialData() async {
    if (!(await isDataEmpty())) return;

    final vapeData = [
      ['Mod Hexom', 'hexom', 'Mod legendaris dengan power yang sangat stabil dan garansi seumur hidup.'],
      ['Mod Lost Vape Thelema', 'lostvape', 'Chip Quest 2.0 memberikan performa layaknya DNA dengan harga lebih terjangkau.'],
      ['AIO Hexom', 'aiohexom', 'Versi AIO dari Hexohm yang ringkas namun tetap bertenaga.'],
      ['Mod TRML Series', 'trml', 'Desain unik dan ergonomis, sangat nyaman digenggam untuk pemakaian harian.'],
      ['Mod Panda V2', 'panda_v2', 'Edisi khusus dengan material premium dan firing yang sangat responsif.'],
      ['Pod Caliburn', 'podcaliburn', 'Pod Caliburn dari Uwell terkenal karena kualitas rasa yang sangat baik dan performa konsisten, dengan sistem sederhana yang mudah digunakan baik dengan tombol maupun auto-draw.'],
      ['Pod Foom', 'podfoom', 'Foom X WG adalah pod entry-level yang sangat simpel dengan airflow tetap dan tarikan cenderung berat, sehingga memberikan sensasi yang mirip rokok dan cocok untuk pengguna yang baru beralih ke vape.'],
      ['Pod Lost Vape', 'podlsungu', 'Ursa Nano dari Lost Vape dikenal ringan dengan baterai besar di kelasnya serta kualitas rasa yang stabil, menjadikannya pilihan populer untuk pemula maupun pengguna yang mengutamakan konsistensi.'],
      ['Pod TRML T28', 'trmlt28', 'Pod TRML T28 adalah perangkat vape dengan desain modern dan fitur yang cukup lengkap seperti airflow adjustable dan baterai besar, sehingga memberikan keseimbangan antara rasa yang kuat dan penggunaan yang tahan lama.'],
      ['Pod Nix', 'podnix', 'Pod Nixx merupakan perangkat yang fokus pada kesederhanaan dan kepraktisan, biasanya tanpa banyak pengaturan, cocok untuk pengguna yang menginginkan pengalaman vaping yang mudah dan langsung pakai.'],
    ];

    for (final item in vapeData) {
      await insertJournal(item[0], 'Vape', item[1], item[2]);
    }

    final liquidData = [
      ['Breakfast Oat', 'breakfast', 'Rasa sereal gandum susu yang sangat creamy dan manisnya pas.'],
      ['Banlis Edition', 'banlis', 'Perpaduan rasa dessert yang tebal, cocok untuk pecinta liquid creamy.'],
      ['Takis Liquid', 'takis', 'Rasa buah-buahan segar dengan sensasi dingin yang pas di tenggorokan.'],
      ['MELDS', 'melds', 'Liquid legendaris dengan aroma yang sangat kuat dan throt-hit yang halus.'],
      ['Foom HoneyDew', 'liquid_foom_honeydew', 'Liquid Pods Honey Dew adalah cairan vape dengan rasa segar manis dari buah Honeydew melon. Liquid ini dirancang khusus untuk perangkat pod, menghasilkan uap yang halus dengan sensasi rasa buah yang ringan dan cocok untuk penggunaan sehari-hari.'],
      ['Bequ HoneyDew', 'liquidbequhoneydew', 'Bequ Honey Dew adalah liquid vape rasa buah Honeydew melon yang dikombinasikan dengan sensasi dingin (ice). Liquid ini dirancang khusus untuk perangkat pod (saltnic), memberikan rasa manis segar dengan hembusan dingin yang ringan dan nyaman di tenggorokan.'],
      ['Bequ Peach', 'lqdbequpeach', 'Bequ Peach adalah liquid rasa buah persik (peach) dengan sentuhan dingin khas Bequ yang smooth.'],
      ['Foom IceBerry', 'lqdfoomiceberrry', 'Ice Berry adalah liquid dengan perpaduan berbagai buah berry yang dikombinasikan dengan sensasi dingin (ice).'],
      ['Pareccuu Mangga', 'lqdpareccu', 'Parecu Mango adalah liquid dengan rasa mangga yang cenderung creamy (seperti mango ice cream), bukan cuma fruity biasa.'],
    ];

    for (final item in liquidData) {
      await insertJournal(item[0], 'Liquid', item[1], item[2]);
    }
  }
}
