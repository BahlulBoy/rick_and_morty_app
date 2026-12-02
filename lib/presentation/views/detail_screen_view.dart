import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_app/core/utils/enums.dart';
import 'package:rick_morty_app/presentation/states/character_provider.dart';
import 'package:rick_morty_app/presentation/states/rate_provider.dart';
import 'package:rick_morty_app/presentation/widgets/character_data_grid_widget.dart';
import 'package:intl/intl.dart';
import 'package:rick_morty_app/presentation/widgets/error_placeholder_widget.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/entities/character_entity.dart';
import '../widgets/dialog_delete_rating.dart';
import '../widgets/shimmer_detail_view_widget.dart';

class DetailScreenView extends StatefulWidget {
  const DetailScreenView({
    super.key,
    required this.id,
  });

  final String id;

  @override
  State<DetailScreenView> createState() => _DetailScreenViewState();
}

class _DetailScreenViewState extends State<DetailScreenView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CharacterProvider>().fetchDetailCharacter(id: widget.id);
      context.read<RateProvider>().getSingleRate(int.tryParse(widget.id)!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        title: Text(
          "#${widget.id}",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        actions: [
          Consumer<CharacterProvider>(
            builder: (context, value, child) {
              final character = value.detailState.data;

              if (character != null && "${character.id}" == widget.id) {
                return IconButton(
                  onPressed: () {
                    SharePlus.instance.share(ShareParams(
                      title: "${character.name}",
                      text: "I want to share a character from the Rick and Morty series!\n\nName: ${character.name}\nStatus: ${character.status}\nSpecies: ${character.species}\nGender: ${character.gender}\nOrigin: ${character.origin?.name}\n\nDo you have a favorite character from the series? Share yours too!",

                    ));
                  },
                  icon: Icon(Icons.share_sharp),
                );
              }

              return SizedBox.shrink();
            },
          ),
        ],
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SafeArea(
        child: ListView(
          children: [
            Consumer<CharacterProvider>(
              builder: (context, value, child) {
                if (value.detailState.status == StateStatus.loading) {
                  return ShimmerDetailViewWidget();
                }

                if (value.detailState.id == widget.id) {
                  if (value.detailState.status == StateStatus.failed) {
                    return ErrorPlaceholderWidget(
                      onClickButton: () {
                        context.read<CharacterProvider>().fetchDetailCharacter(id: widget.id);
                      },
                    );
                  } else if (value.detailState.status == StateStatus.success) {
                    CharacterEntity? data = value.detailState.data;

                    if (data == null) {
                      return ErrorPlaceholderWidget(
                        onClickButton: () {
                          context.read<CharacterProvider>().fetchDetailCharacter(id: widget.id);
                        },
                      );
                    }

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: double.maxFinite,
                          height: 220,
                          child: CachedNetworkImage(
                            imageUrl: data.image ?? "",
                            errorWidget: (context, url, error) => Container(
                              color: Colors.green,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.name ?? "-",
                                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Divider(),
                              const SizedBox(height: 8),
                              CharacterDataGridWidget(
                                startTitle: "Status",
                                startValue: data.status,
                                endTitle: "Gender",
                                endValue: data.gender,
                              ),
                              const SizedBox(height: 16),
                              CharacterDataGridWidget(
                                startTitle: "Origin",
                                startValue: data.origin?.name,
                                endTitle: "Location",
                                endValue: data.location?.name,
                              ),
                              const SizedBox(height: 16),
                              CharacterDataGridWidget(
                                startTitle: "Species",
                                startValue: data.species,
                                endTitle: "Date created",
                                endValue: (data.created != null)
                                  ? DateFormat("dd MMMM yyyy").format(data.created!)
                                  : "",
                              ),
                              const SizedBox(height: 8),
                              const Divider(),
                              const SizedBox(height: 8),
                              Consumer<RateProvider>(
                                builder: (context, value, child) {
                                  if (value.singleRateState.status == StateStatus.success
                                      && "${value.singleRateState.id}" == widget.id) {
                                    var dataRate = value.singleRateState.data;
                                    if (dataRate != null) {
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          const SizedBox(width: double.maxFinite),
                                          Text(
                                            "My rating",
                                            style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                              color: Theme.of(context).colorScheme.secondary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: List.generate(5, (index) {
                                              var value = index + 1;
                                              return Icon(
                                                (value <= (dataRate.rating ?? 0)) ? Icons.star : Icons.star_border,
                                                color: Theme.of(context).primaryColor,
                                                size: 40,
                                              );
                                            }),
                                          ),
                                          const SizedBox(height: 24),
                                          Text(
                                            "\"${dataRate.review ?? "-"}\"",
                                            style: Theme.of(context).textTheme.bodyMedium,
                                          ),
                                          const SizedBox(height: 16),
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton.filled(
                                                onPressed: () {
                                                  context.push(
                                                    "/detail/${widget.id}/rate",
                                                    extra: {
                                                      "data": data,
                                                      "prev": dataRate,
                                                    }
                                                  );
                                                },
                                                icon: Icon(Icons.edit),
                                              ),
                                              const SizedBox(width: 16),
                                              IconButton.filledTonal(
                                                onPressed: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) => DialogDeleteRating(
                                                      id: widget.id,
                                                    ),
                                                  );
                                                },
                                                icon: Icon(Icons.delete),
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    } else {
                                      return Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          FilledButton.icon(
                                            onPressed: () {
                                              context.push(
                                                "/detail/${widget.id}/rate",
                                                extra: {
                                                  "data": data,
                                                },
                                              );
                                            },
                                            label: Text("Rate this character!"),
                                            icon: Icon(Icons.star),
                                          ),
                                        ],
                                      );
                                    }
                                  } else {
                                    return SizedBox.shrink();
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                }

                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
