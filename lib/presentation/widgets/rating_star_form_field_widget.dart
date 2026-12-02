import 'package:material_ui/material_ui.dart';

class RatingStarFormFieldWidget extends FormField<int> {
  RatingStarFormFieldWidget({
    super.key,
    ValueNotifier<int>? controller,
    int super.initialValue = 0,
    super.validator,
    void Function(int)? onChange,
  }) : super(
    builder: (field) {
      final rating = field.value ?? 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              final value = index + 1;
              final isSelected = value <= rating;

              return IconButton(
                onPressed: () {
                  field.didChange(value);
                  if (onChange != null) {
                    onChange(value);
                  }
                  if (controller != null) {
                    controller.value = value;
                  }
                },
                icon: Icon(
                  isSelected ? Icons.star : Icons.star_border,
                  color: isSelected ? Theme.of(field.context).primaryColor : null,
                  size: 40,
                ),
              );
            }),
          ),
          if (field.errorText != null) ...[
            const SizedBox(height: 16),
            Text(
              field.errorText ?? "",
              style: Theme.of(field.context).textTheme.labelMedium!.copyWith(
                color: Colors.red,
              ),
            ),
          ]
        ],
      );
    }
  );
}