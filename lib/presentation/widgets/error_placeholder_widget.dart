import 'package:material_ui/material_ui.dart';

class ErrorPlaceholderWidget extends StatelessWidget {
  const ErrorPlaceholderWidget({super.key, this.onClickButton});

  final void Function()? onClickButton;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Something when wrong",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(
            "Couldn't load the data. Please try again.",
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: Colors.red,
            ),
          ),
          if (onClickButton != null) ...[
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                onClickButton!();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text("Try Again"),
            ),
          ]
        ],
      ),
    );
  }
}
