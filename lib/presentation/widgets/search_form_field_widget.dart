import 'package:material_ui/material_ui.dart';

class SearchFormFieldWidget extends StatelessWidget {
  const SearchFormFieldWidget({super.key, this.controller, this.onChange});

  final TextEditingController? controller;
  final void Function(String value)? onChange;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autofocus: false,
      controller: controller,
      decoration: InputDecoration(
        hintText: "Search character",
        hintStyle: Theme.of(context).textTheme.bodySmall,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(8),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 0,
        ),
        suffixIcon: const Icon(Icons.search),
      ),
      onChanged: onChange,
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }
}
