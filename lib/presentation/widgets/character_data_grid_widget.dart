import 'package:material_ui/material_ui.dart';

class CharacterDataGridWidget extends StatelessWidget {
  const CharacterDataGridWidget({
    super.key,
    this.startTitle,
    this.startValue,
    this.endTitle,
    this.endValue,
  });

  final String? startTitle;
  final String? startValue;
  final String? endTitle;
  final String? endValue;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (startTitle !=  null) Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                startTitle ?? "-",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                startValue ?? "-",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
        if (endTitle != null && startTitle != null) const SizedBox(width: 8),
        if (endTitle != null) Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                endTitle ?? "-",
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                endValue ?? "-",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
