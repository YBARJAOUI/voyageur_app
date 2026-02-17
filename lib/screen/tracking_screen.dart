import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart'; // Import nécessaire pour la navigation
import 'package:latlong2/latlong.dart';
import 'package:voyageur_app/widgets/info_button.dart';
import 'package:voyageur_app/widgets/marker.dart';
import '../config/theme.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final agadirKasbah = const LatLng(30.4293, -9.6133);
    final agadirPin = const LatLng(30.4250, -9.6100);
    final agadirSouk = const LatLng(30.4116, -9.5960);
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)],
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textDark, size: 20),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        centerTitle: true,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            "Page de Suivi",
            style: TextStyle(
              color: AppColors.textDark,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        actions: const [
          InfoButton(isMapMode: true),
          SizedBox(width: 10),
        ],
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: agadirKasbah,
              initialZoom: 14.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.voyageur.app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: agadirKasbah,
                    width: 280,
                    height: 80,
                    alignment: const Alignment(-0.9, 0.5),
                    child: const MapMarker(
                      number: "1",
                      label: "Kasbah d'Agadir Oufella",
                      isActive: true,
                    ),
                  ),
                  Marker(
                    point: agadirPin,
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(blurRadius: 5, color: Colors.black26)]
                      ),
                      child: const Icon(Icons.location_on, color: AppColors.primaryBlue, size: 28),
                    ),
                  ),
                  Marker(
                    point: agadirSouk,
                    width: 150,
                    height: 60,
                    alignment: const Alignment(-0.85, 0.0),
                    child: const MapMarker(
                      number: "4",
                      label: "Souk | Stg",
                      isActive: false,
                    ),
                  ),
                ],
              ),
            ],
          ),

          Positioned(
            top: topPadding + kToolbarHeight + 20,
            left: 20,
            right: 20,
            child: GestureDetector( 
              onTap: () {
                context.pushNamed('summary'); 
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Color(0xFF69B698),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.groups, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 15),
                    const Flexible(
                      child: Text(
                        "Page de Suivi des Étapes",
                        style: TextStyle(
                          color: AppColors.textDark,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
