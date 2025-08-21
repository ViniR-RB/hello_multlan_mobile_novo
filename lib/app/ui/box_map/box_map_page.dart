import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/error_translator.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/models/latitude_longitude_model.dart';
import 'package:hello_multlan/app/ui/box_map/box_map_controller.dart';
import 'package:hello_multlan/app/ui/box_map/commands/get_all_boxes_command.dart';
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
    // ✅ Manter postFrameCallback apenas para inicialização
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(boxMapControllerProvider)
        ..watchUserLocation()
        ..getAllBoxes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(boxMapControllerProvider);

    ref.listen<AsyncValue<LatitudeLongitudeModel?>>(
      getUserLocationCommandProvider,
      (previous, next) {
        next.whenOrNull(
          loading: () => {
            if (context.mounted) {showLoader()},
          },
          data: (location) {
            if (location != null) {
              hiddenLoader();
              controller.moveToLocation(
                location.latitude,
                location.longitude,
              );
            }
          },
          error: (error, stackStrace) {
            hiddenLoader();
            if (error is AppException) {
              showErrorSnackBar(
                ErrorTranslator.translate(context, error),
              );
            }
          },
        );
      },
    );

    return Scaffold(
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
                  final boxesState = ref.watch(getAllBoxesCommandProvider);

                  return boxesState.maybeWhen(
                    data: (boxes) {
                      if (boxes == null || boxes.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      return MarkerLayer(
                        markers: boxes.map((box) {
                          return Marker(
                            point: LatLng(
                              double.parse(box.latitude),
                              double.parse(box.longitude),
                            ),
                            width: 40,
                            height: 40,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.red,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.red.withAlpha(128),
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
                              child: const Icon(
                                Icons.location_on,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                    orElse: () => const SizedBox.shrink(), // Para loading/error
                  );
                },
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
                        if (err is AppException) {
                          showErrorSnackBar(
                            ErrorTranslator.translate(context, err),
                          );
                        } else {
                          showErrorSnackBar("Erro ao obter localização");
                        }
                      });
                      return const SizedBox.shrink();
                    },
                    data: (location) {
                      if (location == null) {
                        return const SizedBox.shrink();
                      }

                      return MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(
                              location.latitude,
                              location.longitude,
                            ),
                            width: 30,
                            height: 30,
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
                                  width: 3,
                                ),
                              ),
                              child: const Icon(
                                Icons.my_location,
                                color: Colors.white,
                                size: 16,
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
        ],
      ),
    );
  }
}
