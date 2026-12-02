import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_app/core/utils/enums.dart';
import 'package:rick_morty_app/presentation/states/rate_provider.dart';
import 'package:rick_morty_app/presentation/widgets/dialog_delete_rating.dart';
import 'package:rick_morty_app/presentation/widgets/error_placeholder_widget.dart';

class RatingsScreenView extends StatefulWidget {
  const RatingsScreenView({super.key});

  @override
  State<RatingsScreenView> createState() => _RatingsScreenViewState();
}

class _RatingsScreenViewState extends State<RatingsScreenView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RateProvider>().getListRate();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        child: Consumer<RateProvider>(
          builder: (context, value, child) {
            if (value.listRateState.status == StateStatus.failed) {
              return ErrorPlaceholderWidget(
                onClickButton: () {
                  context.read<RateProvider>().getListRate();
                },
              );
            } else if ((value.listRateState.data?.length ?? 0) == 0) {
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<RateProvider>().getListRate();
                },
                child: ListView(
                  children: [
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.5,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Rating data is still empty",
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<RateProvider>().getListRate();
              },
              child: ListView.separated(
                itemCount: (value.listRateState.data?.length ?? 0),
                itemBuilder: (context, index) {
                  var entity = (value.listRateState.data ?? [])[index];

                  return InkWell(
                    onTap: () {
                      context.push("/detail/${entity.characterId}");
                    },
                    child: SizedBox(
                      width: double.maxFinite,
                      child: Row(
                        children: [
                          Flexible(
                            flex: 3,
                            child: AspectRatio(
                              aspectRatio: 1/1,
                              child: CachedNetworkImage(
                                imageUrl: entity.character?.image ?? "",
                                placeholder: (context, url) => Center(
                                  child: CircularProgressIndicator(),
                                ),
                                errorWidget: (context, url, error) => Center(
                                  child: Icon(Icons.image_not_supported_outlined),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            flex: 7,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entity.character?.name ?? "-",
                                  style: Theme.of(context).textTheme.titleMedium,
                                ),
                                Text(
                                  "${entity.character?.species ?? ""} - ${entity.character?.origin?.name}",
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: List.generate(5, (index) {

                                    return Icon(
                                      ((index + 1) > (entity.rating ?? 0))
                                          ? Icons.star_outline
                                          : Icons.star,
                                      size: 16,
                                      color: Theme.of(context).primaryColor,
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton.filled(
                                onPressed: () {
                                  context.push(
                                    "/detail/${entity.characterId}/rate",
                                    extra: {
                                      "data": entity.character?.toCharacterEntity(),
                                      "prev": entity,
                                    },
                                  );
                                },
                                icon: Icon(
                                  Icons.edit,
                                ),
                              ),
                              IconButton.filledTonal(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => DialogDeleteRating(id: "${entity.characterId}"),
                                  );
                                },
                                icon: Icon(
                                  Icons.delete,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 16),
              ),
            );
          },
        ),
      ),
    );
  }
}
