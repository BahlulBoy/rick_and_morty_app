import 'package:material_ui/material_ui.dart';

bool isThereCurrentDialogShowing(BuildContext context)
=> ModalRoute.of(context)?.isCurrent != true;

class DialogAction {
  static void showLoadingDialog(BuildContext context) {
    if (isThereCurrentDialogShowing(context)) {
      Navigator.of(context).pop();
    }
    
    showDialog(
      context: context,
      builder: (_) => Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}