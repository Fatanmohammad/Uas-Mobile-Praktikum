<<<<<<< HEAD
# Essence Vape Journal — Flutter Version

Konversi dari Android Studio (Java) ke **Flutter (Dart)**

---

## 📁 Struktur Project

```
essence_vape_flutter/
├── lib/
│   ├── main.dart                        ← Entry point aplikasi
│   ├── models/
│   │   ├── vape_item.dart               ← Pengganti VapeItem.java
│   │   └── serp_maps_response.dart      ← Pengganti SerpMapsResponse.java
│   ├── services/
│   │   ├── database_helper.dart         ← Pengganti DatabaseHelper.java
│   │   └── serp_api_service.dart        ← Pengganti RetrofitClient + SerpApiService.java
│   └── screens/
│       ├── login_screen.dart            ← Pengganti LoginActivity.java
│       ├── register_screen.dart         ← Pengganti RegisterActivity.java
│       ├── home_screen.dart             ← Pengganti MainActivity.java (Bottom Nav)
│       ├── katalog_screen.dart          ← Pengganti KatalogFragment + JournalAdapter
│       ├── store_screen.dart            ← Pengganti StoreFragment + VapeStoreAdapter
│       └── profile_screen.dart          ← Pengganti ProfileFragment.java
├── assets/
│   └── images/                          ← Letakkan semua gambar produk di sini (PNG)
└── pubspec.yaml
```

---

## 🚀 Cara Setup & Menjalankan

### 1. Buka project di VS Code / Android Studio
```bash
cd essence_vape_flutter
flutter pub get
```

### 2. Tambahkan gambar produk
Buat folder `assets/images/` dan masukkan file gambar berikut (format `.png`):

**Vape:**
- `hexom.png`, `lostvape.png`, `aiohexom.png`, `trml.png`, `panda_v2.png`
- `podcaliburn.png`, `podfoom.png`, `podlsungu.png`, `trmlt28.png`, `podnix.png`

**Liquid:**
- `breakfast.png`, `banlis.png`, `takis.png`, `melds.png`
- `liquid_foom_honeydew.png`, `liquidbequhoneydew.png`, `lqdbequpeach.png`
- `lqdfoomiceberrry.png`, `lqdpareccu.png`

> Gambar diambil dari folder `drawable` di project Android lama Anda. Rename ke format `.png` jika belum.

### 3. Jalankan aplikasi
```bash
flutter run
```

---

## 📦 Dependencies yang Digunakan

| Package | Fungsi | Pengganti Android |
|---|---|---|
| `sqflite` | Database lokal SQLite | SQLiteOpenHelper |
| `path` | Helper path database | — |
| `shared_preferences` | Simpan session login | SharedPreferences |
| `http` | HTTP request ke SerpAPI | Retrofit + OkHttp |

---

## ⚙️ Konfigurasi SerpAPI

Buka file `lib/services/serp_api_service.dart` dan ganti API Key:

```dart
static const String _apiKey = 'MASUKKAN_API_KEY_ANDA_DI_SINI';
```

Lokasi pencarian default: Jakarta `-6.2000, 106.8166`  
Bisa diganti di parameter `location` pada fungsi `searchVapeStores()`.

---

## 🔄 Pemetaan Komponen Android → Flutter

| Android (Java) | Flutter (Dart) |
|---|---|
| `Activity` | `StatefulWidget` / `Screen` |
| `Fragment` | `Widget` / `Screen` |
| `RecyclerView` | `ListView.builder` / `GridView.builder` |
| `BottomNavigationView` | `BottomNavigationBar` |
| `SQLiteOpenHelper` | `sqflite` package |
| `SharedPreferences` | `shared_preferences` package |
| `Retrofit` | `http` package |
| `GSON @SerializedName` | Manual `fromJson` factory |
| `Dialog` | `showDialog()` + `Dialog` widget |
| `Toast` | `SnackBar` |
| `GridLayoutManager(2)` | `SliverGridDelegateWithFixedCrossAxisCount(2)` |
| `R.drawable.xxx` | `assets/images/xxx.png` |
=======
# UAS-Praktikum-Mobile
>>>>>>> 4f96bd60040cfe0dd45d6cbb0ada07098e5698a6
