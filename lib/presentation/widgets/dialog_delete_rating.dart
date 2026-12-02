import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_app/core/utils/enums.dart';
import 'package:rick_morty_app/presentation/states/rate_provider.dart';

import '../../core/utils/dialog_action.dart';
import '../../core/utils/flash_message.dart';

class DialogDeleteRating extends StatefulWidget {
  const DialogDeleteRating({
    super.key,
    required this.id,
  });

  final String id;

  @override
  State<DialogDeleteRating> createState() => _DialogDeleteRatingState();
}

class _DialogDeleteRatingState extends State<DialogDeleteRating> {
  late RateProvider rateProvider;

  @override
  void initState() {
    super.initState();
    rateProvider = context.read<RateProvider>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      rateProvider.addListener(deleteEventListener);
    });
  }

  @override
  void dispose() {
    rateProvider.removeListener(deleteEventListener);
    super.dispose();
  }

  void deleteEventListener() {
    if (!mounted) return;

    var deleteRateState = context.read<RateProvider>().deleteRateState;

    if ("${deleteRateState.id}" == widget.id) {
      if (deleteRateState.status == StateStatus.failed) {
        Navigator.of(context).pop();
        FlashMessage.error(
          context,
          title: "Failed",
          message: "Failed to delete data",
        );
      } else if (deleteRateState.status == StateStatus.success) {
        Navigator.of(context).pop();
        FlashMessage.success(
          context,
          title: "Success",
          message: "Data deleted successfully",
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<RateProvider>(
          builder: (context, value, child) {
            final deletedState = value.deleteRateState;

            if (deletedState.status == StateStatus.loading) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: SizedBox(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                ],
              );
            } else {
              return Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Delete this rating?',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () {
                          context.read<RateProvider>().deleteRate(int.tryParse(widget.id) ?? 0);
                        },
                        child: Text("Delete"),
                      ),
                    ],
                  ),
                ],
              );
            }
          },
        ),
        // child: Column(
        //   mainAxisSize: MainAxisSize.min,
        //   children: [
        //     Center(
        //       child: SizedBox(
        //         child: CircularProgressIndicator(),
        //       ),
        //     ),
        //   ],
        // ),
        // child: Column(
        //   mainAxisSize: MainAxisSize.min,
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     Text(
        //       'Delete this rating?',
        //       style: Theme.of(context).textTheme.titleLarge!.copyWith(
        //         fontWeight: FontWeight.w700,
        //         color: Theme.of(context).primaryColor,
        //       ),
        //     ),
        //     const SizedBox(height: 16),
        //     Row(
        //       mainAxisSize: MainAxisSize.max,
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         ElevatedButton(
        //           onPressed: () {
        //             Navigator.pop(context);
        //           },
        //           child: Text("Cancel"),
        //         ),
        //         const SizedBox(width: 8),
        //         FilledButton(
        //           onPressed: () {},
        //           child: Text("Delete"),
        //         ),
        //       ],
        //     ),
        //   ],
        // ),
      ),
    );
  }
}
