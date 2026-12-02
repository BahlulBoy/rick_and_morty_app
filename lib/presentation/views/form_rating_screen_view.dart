
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_app/core/utils/dialog_action.dart';
import 'package:rick_morty_app/core/utils/enums.dart';
import 'package:rick_morty_app/core/utils/flash_message.dart';
import 'package:rick_morty_app/domain/entities/rate_character_entity.dart';
import 'package:rick_morty_app/presentation/states/rate_provider.dart';
import 'package:rick_morty_app/presentation/widgets/rating_star_form_field_widget.dart';

import '../../domain/entities/character_entity.dart';
import '../../domain/entities/rate_entity.dart';

class FormRatingScreenView extends StatefulWidget {
  const FormRatingScreenView({
    super.key,
    required this.data,
    this.prevRate,
  });

  final CharacterEntity data;
  final RateEntity? prevRate;

  @override
  State<FormRatingScreenView> createState() => _FormRatingScreenViewState();
}

class _FormRatingScreenViewState extends State<FormRatingScreenView> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController reviewTextController = TextEditingController();
  final ValueNotifier<int> ratingController = ValueNotifier(0);
  final ValueNotifier<int> reviewTextCount = ValueNotifier(0);

  late RateProvider rateProvider;
  late bool isUpdate;

  @override
  void initState() {
    isUpdate = widget.prevRate != null;
    super.initState();
    rateProvider = context.read<RateProvider>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isUpdate) {
        reviewTextController.text = widget.prevRate?.review ?? "";
        ratingController.value = widget.prevRate?.rating ?? 0;
        rateProvider.addListener(
          rateUpdateProviderListener,
        );
      } else {
        rateProvider.addListener(
          ratePostProviderListener,
        );
      }
    });
  }

  @override
  void dispose() {
    if (isUpdate) {
      rateProvider.removeListener(
        ratePostProviderListener,
      );
    } else {
      rateProvider.removeListener(rateUpdateProviderListener);
    }
    reviewTextController.dispose();
    ratingController.dispose();
    reviewTextCount.dispose();
    super.dispose();
  }

  void ratePostProviderListener() {
    if (!mounted) return;

    var postRateState = context.read<RateProvider>().postRateState;

    if (postRateState.id == widget.data.id) {
      if (postRateState.status == StateStatus.loading) {
        if (isThereCurrentDialogShowing(context)) {
          Navigator.of(context).pop();
        }
        DialogAction.showLoadingDialog(context);
      } else if (postRateState.status == StateStatus.failed) {
        if (isThereCurrentDialogShowing(context)) {
          Navigator.of(context).pop();
        }
        FlashMessage.error(
          context,
          title: "Failed",
          message: "Failed to create data",
        );
      } else if (postRateState.status == StateStatus.success) {
        if (isThereCurrentDialogShowing(context)) {
          Navigator.of(context).pop();
        }
        context.pop(true);
        FlashMessage.success(
          context,
          title: "Success",
          message: "Data created successfully",
        );
      }
    }
  }

  void rateUpdateProviderListener() {
    if (!mounted) return;

    var updateRateState = context.read<RateProvider>().updateRateState;

    if (updateRateState.id == widget.data.id) {
      if (updateRateState.status == StateStatus.loading) {
        if (isThereCurrentDialogShowing(context)) {
          Navigator.of(context).pop();
        }
        DialogAction.showLoadingDialog(context);
      } else if (updateRateState.status == StateStatus.failed) {
        if (isThereCurrentDialogShowing(context)) {
          Navigator.of(context).pop();
        }
        FlashMessage.error(
          context,
          title: "Failed",
          message: "Failed to update data",
        );
      } else if (updateRateState.status == StateStatus.success) {
        if (isThereCurrentDialogShowing(context)) {
          Navigator.of(context).pop();
        }
        context.pop(true);
        FlashMessage.success(
          context,
          title: "Success",
          message: "Data updated successfully",
        );
      }
    }
  }

  void onSubmit() {
    if (formKey.currentState!.validate()) {
      if (!isUpdate) {
        context.read<RateProvider>().postRate(
          rateCharacter: RateCharacterEntity(
            id: widget.data.id,
            name: widget.data.name,
            image: widget.data.image,
            origin: widget.data.origin,
            species: widget.data.species,
          ),
          rating: ratingController.value,
          review: reviewTextController.text,
        );
      } else {
        context.read<RateProvider>().updateRate(
          rateCharacter: RateCharacterEntity(
            id: widget.data.id,
            name: widget.data.name,
            image: widget.data.image,
            origin: widget.data.origin,
            species: widget.data.species,
          ),
          rating: ratingController.value,
          review: reviewTextController.text,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Rate character",
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 8),
            Container(
              width: double.maxFinite,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  SizedBox(
                    width: 80,
                    child: AspectRatio(
                      aspectRatio: 1/1,
                      child: CachedNetworkImage(
                        imageUrl: widget.data.image ?? "",
                        placeholder: (context, url) => Center(
                          child: CircularProgressIndicator(),
                        ),
                        errorWidget: (context, url, error) => Center(
                          child: Icon(Icons.image_not_supported_outlined),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.data.id != null ? "#${widget.data.id}" : "-",
                          style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                        Text(
                          widget.data.name ?? "-",
                          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                        Text(
                          "${widget.data.species} - ${widget.data.origin?.name}",
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What you think about this character?",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  RatingStarFormFieldWidget(
                    controller: ratingController,
                    initialValue: isUpdate
                        ? (widget.prevRate?.rating ?? 0)
                        : 0,
                    validator: (value) {
                      if ((value ?? 0) <= 0) {
                        return "Rating is required";
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "What your's review?",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: reviewTextController,
                    style: Theme.of(context).textTheme.bodyMedium,
                    onChanged: (value) {
                      reviewTextCount.value = value.length;
                    },
                    autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                    validator: (value) {
                      if ((value?.length ?? 0) > 100) {
                        return "Maximum 100 characters allowed.";
                      }

                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: "Your review",
                      border: OutlineInputBorder(),
                      helper: ValueListenableBuilder(
                        valueListenable: reviewTextCount,
                        builder: (context, value, child) => Text(
                          "$value/100",
                          style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            color: (value > 100) ? Colors.red : null,
                          ),
                        ),
                      ),
                    ),
                    minLines: 3,
                    maxLines: 5,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<RateProvider>(
          builder: (context, value, child) {
            bool isPostLoading = value.postRateState.status == StateStatus.loading;
            bool isUpdateLoading = value.updateRateState.status == StateStatus.loading;

            return FilledButton(
              onPressed: (isUpdate ? !isUpdateLoading : !isPostLoading) ? () {
                onSubmit();
              } : null,
              child: Text("Submit"),
            );
          },
        ),
      ),
    );
  }
}
