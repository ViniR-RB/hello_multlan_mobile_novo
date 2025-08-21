import 'package:flutter_map/flutter_map.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/i_geo_locator_repository.dart';
import 'package:hello_multlan/app/data/repositories/repositories_providers.dart';
import 'package:hello_multlan/app/ui/box_map/commands/get_all_boxes_command.dart';
import 'package:hello_multlan/app/ui/box_map/commands/get_user_location_command.dart';
import 'package:latlong2/latlong.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'box_map_controller.g.dart';

class BoxMapController {
  final GetUserLocationCommand _getUserLocationCommand;
  final GetAllBoxesCommand _getAllBoxesCommand;
  late final MapController _flutterMapController;

  MapController get flutterMapController => _flutterMapController;

  BoxMapController({
    required IGeoLocatorRepository geoLocatorRepository,
    required GetUserLocationCommand getUserLocationCommand,
    required GetAllBoxesCommand getAllBoxesCommand,
  }) : _getUserLocationCommand = getUserLocationCommand,
       _getAllBoxesCommand = getAllBoxesCommand {
    _flutterMapController = MapController();
  }

  Future<void> watchUserLocation() => _getUserLocationCommand.execute();

  Future<void> getAllBoxes() => _getAllBoxesCommand.execute();

  void moveToLocation(double latitude, double longitude, {double zoom = 15}) {
    _flutterMapController.move(
      LatLng(latitude, longitude),
      zoom,
    );
  }
}

@riverpod
BoxMapController boxMapController(Ref ref) {
  return BoxMapController(
    geoLocatorRepository: ref.read(geoLocatorRepositoryProvider),
    getUserLocationCommand: ref.watch(getUserLocationCommandProvider.notifier),
    getAllBoxesCommand: ref.watch(getAllBoxesCommandProvider.notifier),
  );
}
