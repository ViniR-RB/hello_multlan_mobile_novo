import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

mixin LoaderMessage<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  var isOpen = false;
  void showLoader() {
    if (isOpen) return;
    isOpen = true;
    showDialog(
      context: context,
      builder: (_) {
        return LoadingAnimationWidget.threeArchedCircle(
          color: Colors.blue,
          size: 60,
        );
      },
      barrierDismissible: true,
    );
  }

  hiddenLoader() {
    if (!isOpen) return;
    isOpen = false;
    Navigator.of(context).pop();
  }

  void showErrorSnackBar(String message) {
    showTopSnackBar(
      Overlay.of(context),
      CustomSnackBar.error(
        message: message,
      ),
    );
  }

  void showSuccessSnackBar(String message) {
    showTopSnackBar(
      Overlay.of(context),
      CustomSnackBar.success(
        message: message,
      ),
    );
  }

  void showInfoSnackBar(String message) {
    showTopSnackBar(
      Overlay.of(context),
      CustomSnackBar.info(
        message: message,
      ),
    );
  }
}
