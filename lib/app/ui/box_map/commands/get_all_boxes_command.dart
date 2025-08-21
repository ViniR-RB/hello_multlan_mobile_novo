import 'package:hello_multlan/app/data/repositories/box/models/box_model.dart';
import 'package:hello_multlan/app/data/repositories/repositories_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_all_boxes_command.g.dart';

@riverpod
class GetAllBoxesCommand extends _$GetAllBoxesCommand {
  @override
  Future<List<BoxModel>?> build() async => null;

  Future<void> execute() async {
    state = AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(boxRepositoryProvider);
      final result = await repo.getAllBox();

      return result.when(
        onSuccess: (boxes) => boxes,
        onFailure: (error) => throw error,
      );
    });
  }
}
