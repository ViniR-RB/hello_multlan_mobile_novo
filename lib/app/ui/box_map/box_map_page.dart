import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/error_translator.dart';
import 'package:hello_multlan/app/ui/box_map/box_map_controller.dart';
import 'package:hello_multlan/app/ui/box_map/commands/get_user_location_command.dart';
import 'package:hello_multlan/app/ui/core/utils/loader_message.dart';
import 'package:latlong2/latlong.dart';

class BoxMapPage extends ConsumerStatefulWidget {
  const BoxMapPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _BoxMapPageState();
}

class _BoxMapPageState extends ConsumerState<BoxMapPage> with LoaderMessage {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller = ref.read(boxMapControllerProvider);
      controller.watchUserLocation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(boxMapControllerProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        mini: true,
        onPressed: () {},
        child: const Icon(Icons.my_location),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: controller.flutterMapController,
            options: MapOptions(
              initialCenter: const LatLng(-5.1750424, -42.7906436),
              keepAlive: true,
              initialZoom: 15,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                maxZoom: 19,
                userAgentPackageName: 'com.dev.vini',
              ),

              Consumer(
                builder: (context, ref, child) {
                  final locationState = ref.watch(
                    getUserLocationCommandProvider,
                  );

                  return locationState.when(
                    loading: () => const SizedBox.shrink(),
                    error: (err, _) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted) {
                          if (err is AppException) {
                            showErrorSnackBar(
                              ErrorTranslator.translate(context, err),
                            );
                          } else {
                            showErrorSnackBar("Erro ao obter localização");
                          }
                        }
                      });
                      return const SizedBox.shrink();
                    },
                    data: (latLong) {
                      if (latLong == null) {
                        return const SizedBox.shrink();
                      }
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted) {
                          controller.moveToLocation(
                            latLong.latitude,
                            latLong.longitude,
                          );
                        }
                      });

                      return MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(latLong.latitude, latLong.longitude),
                            width: 20,
                            height: 20,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blue.withAlpha(128),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ],
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),

          // Positioned(
          //   bottom: 20,
          //   right: 20,
          //   child: FloatingActionButton(
          //     mini: true,
          //     onPressed: () {
          //       final controller = ref.read(boxMapControllerProvider);
          //       controller.centerOnUserLocation();
          //     },
          //     child: const Icon(Icons.my_location),
          //   ),
          // ),
        ],
      ),
    );
  }
}
