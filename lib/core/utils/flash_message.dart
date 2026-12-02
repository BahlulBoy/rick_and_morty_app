import 'package:material_ui/material_ui.dart';
import 'package:rick_morty_app/presentation/widgets/flash_message_snackbar_widget.dart';

class FlashMessage {
  static void success(BuildContext context, {
    String? title,
    String? message,
  }) {
    final scaffoldMessanger = ScaffoldMessenger.of(context);
    final snackbarWidget = SnackBar(
      content: FlashMessageSnackbarWidget(
        title: title ?? "Success",
        icon: Icons.check_circle,
        onClose: () {
          scaffoldMessanger.hideCurrentSnackBar();
        },
        message: message,
        backgroundColor: Colors.green,
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
    );

    scaffoldMessanger.hideCurrentSnackBar();
    scaffoldMessanger.showSnackBar(snackbarWidget);
  }

  static void error(BuildContext context, {
    String? title,
    String? message,
  }) {
    final scaffoldMessanger = ScaffoldMessenger.of(context);
    final snackbarWidget = SnackBar(
      content: FlashMessageSnackbarWidget(
        title: title ?? "Failed",
        icon: Icons.error,
        onClose: () {
          scaffoldMessanger.hideCurrentSnackBar();
        },
        message: message,
        backgroundColor: Colors.red,
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
    );

    scaffoldMessanger.hideCurrentSnackBar();
    scaffoldMessanger.showSnackBar(snackbarWidget);
  }
}