// lib/screens/store_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import '../models/serp_maps_response.dart';
import '../services/serp_api_service.dart';
import '../utils/app_theme.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  // Khusus Essence Vape: data API tidak dipakai.
  List<MapLocation> _stores = [];
  bool _isLoading = false;
  String? _errorMessage;


  // Update koordinat toko Essence Vape ke Huntap Tondo 2 Blok D3 06
  static const double _storeLat = -0.8493564;
  static const double _storeLng = 119.9048110;

  @override
  void initState() {
    super.initState();
    // Halaman Store hanya menampilkan Essence Vape.
    // Data toko lain dari API tidak diperlukan.
    setState(() {
      _isLoading = false;
      _errorMessage = null;
      _stores = [];
    });
  }


  Future<void> _fetchVapeStores() async {
    setState(() { _isLoading = true; _errorMessage = null; });
    try {
      final response = await SerpApiService().searchVapeStores();
      if (mounted) setState(() { _stores = response.localResults; _isLoading = false; });
    } catch (e) {
      if (mounted) setState(() { _errorMessage = e.toString(); _isLoading = false; });
    }
  }

  void _showStoreDetail(MapLocation store) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Container(
          decoration: BoxDecoration(
            gradient: AppTheme.cardGradient,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
            boxShadow: AppTheme.goldShadow,
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Icon(Icons.store, color: Colors.white70, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(store.title,
                          style: GoogleFonts.playfairDisplay(
                              color: Colors.white, fontSize: 17,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Divider(color: Colors.white.withOpacity(0.1)),
                const SizedBox(height: 16),
                _detailRow(Icons.location_on, store.address),
                const SizedBox(height: 10),
                _detailRow(Icons.star,
                    '${store.rating.toStringAsFixed(1)} / 5.0  •  ${store.reviews} ulasan'),
                if (store.gps != null) ...[
                  const SizedBox(height: 10),
                  _detailRow(Icons.map_outlined,
                      '${store.gps!.latitude.toStringAsFixed(4)}, ${store.gps!.longitude.toStringAsFixed(4)}'),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: AppTheme.goldButton,
                    child: Text('Tutup',
                        style: GoogleFonts.raleway(
                            fontWeight: FontWeight.bold,
                            fontSize: 14, letterSpacing: 2)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(text,
              style: GoogleFonts.raleway(color: Colors.white60, fontSize: 13)),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        title: ShaderMask(
          shaderCallback: (bounds) => AppTheme.goldGradient.createShader(bounds),
          child: Text('Store Essence Vape',
              style: GoogleFonts.playfairDisplay(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),

        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white70),
            onPressed: _fetchVapeStores,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1,
              decoration: BoxDecoration(gradient: AppTheme.goldGradient)),
        ),
      ),
      body: Column(
        children: [
          _buildMap(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return Container(

      height: 220,
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
        boxShadow: AppTheme.goldShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: const LatLng(_storeLat, _storeLng),
                initialZoom: 15,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.tess',
                ),
                MarkerLayer(
                  markers: [
                    // MARKER ESSENCE VAPE (TITIK ANDA)
                    Marker(
                      point: const LatLng(_storeLat, _storeLng),
                      width: 80,
                      height: 80,
                      child: GestureDetector(
                        onTap: () {
                          // Menampilkan detail saat pin Essence Vape diklik
                          _showStoreDetail(MapLocation(
                            title: 'Essence Vape',
                            address: 'Jl. Pue Lombe Huntap Tondo 2 Blok D3 06',
                            rating: 5.0,
                            reviews: 100,
                            gps: GpsCoordinates(latitude: _storeLat, longitude: _storeLng),
                          ));
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: Colors.white),
                              ),
                              child: Text('Essence\nVape',
                                  style: GoogleFonts.raleway(
                                      color: Colors.white,
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center),
                            ),
                            const Icon(Icons.location_pin,
                                color: Color.fromARGB(255, 255, 7, 7), size: 30),
                          ],
                        ),
                      ),
                    ),
                    // MARKER TOKO LAIN DIHAPUS: hanya Essence Vape yang ditampilkan

                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    // Karena hanya menampilkan Essence Vape, body tidak lagi bergantung
    // pada hasil dari API.
    final essence = MapLocation(
      title: 'Essence Vape',
      address: 'Jl. Pue Lombe Huntap Tondo 2 Blok D3 06',
      rating: 5.0,
      reviews: 100,
      gps: GpsCoordinates(latitude: _storeLat, longitude: _storeLng),
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      children: [
        _buildStoreCard(essence),
      ],
    );
  }


  Widget _buildStoreCard(MapLocation store) {
    return GestureDetector(
      onTap: () => _showStoreDetail(store),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          gradient: AppTheme.cardGradient,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          boxShadow: AppTheme.goldShadow,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white24, width: 1),
                ),
                child: const Icon(Icons.store, color: Colors.white70, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(store.title,
                        style: GoogleFonts.raleway(
                            color: Colors.white,
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.location_on,
                          color: Colors.white38, size: 13),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(store.address,
                            style: GoogleFonts.raleway(
                                color: Colors.white54, fontSize: 12),
                            maxLines: 2, overflow: TextOverflow.ellipsis),
                      ),
                    ]),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.star, color: Colors.white70, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '${store.rating.toStringAsFixed(1)}  •  ${store.reviews} ulasan',
                        style: GoogleFonts.raleway(
                            color: Colors.white60,
                            fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}