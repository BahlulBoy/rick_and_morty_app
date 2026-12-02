import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_app/core/utils/enums.dart';
import 'package:rick_morty_app/presentation/states/character_provider.dart';
import 'package:rick_morty_app/presentation/widgets/character_card_widget.dart';
import 'package:shimmer/shimmer.dart';

import '../widgets/error_placeholder_widget.dart';
import '../widgets/search_form_field_widget.dart';

class ListScreenView extends StatefulWidget {
  const ListScreenView({super.key});

  @override
  State<ListScreenView> createState() => _ListScreenViewState();
}

class _ListScreenViewState extends State<ListScreenView> {
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  Timer? searchDebounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CharacterProvider>().fetchListCharacter(isRefresh: true);
      scrollController.addListener(onScrollList);
    });
  }

  @override
  void dispose() {
    searchDebounce?.cancel();
    scrollController.removeListener(onScrollList);
    scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void searchHandler(String value) {
    if (searchDebounce?.isActive ?? false) {
      searchDebounce?.cancel();
    }
    searchDebounce = Timer(
      const Duration(milliseconds: 600),
          () {
        context.read<CharacterProvider>().fetchListCharacter(search: value, isRefresh: true);
      },
    );
  }

  void onScrollList() {
    final position = scrollController.position;

    if (position.extentAfter < 300) {
      final provider = context.read<CharacterProvider>();

      if (provider.listState.status == StateStatus.success
          && provider.listState.hasMore == true) {
        provider.fetchListCharacter(loadMore: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: SearchFormFieldWidget(
              controller: searchController,
              onChange: (value) {
                searchHandler(value);
              },
            ),
          ),
          Expanded(
            child: Consumer<CharacterProvider>(
              builder: (context, value, child) {
                var listState = value.listState;
                bool loadMore = listState.status == StateStatus.failed
                    || listState.status == StateStatus.loading;

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<CharacterProvider>().fetchListCharacter(
                      isRefresh: true,
                      search: searchController.text,
                    );
                  },
                  child: Builder(
                    builder: (context) {
                      if (listState.data.isEmpty && !loadMore) {
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Text(
                                "Data is empty",
                                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return ListView.separated(
                        controller: scrollController,
                        itemCount: listState.data.length + (loadMore ? 1 : 0),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemBuilder: (context, index) {
                          if (index == listState.data.length && loadMore) {
                            if (listState.status == StateStatus.loading) {
                              return Shimmer.fromColors(
                                baseColor: Colors.grey.shade200,
                                highlightColor: Colors.grey.shade300,
                                child: Column(
                                  children: List.generate(4, (index) {
                                    final value = (index + 1) % 2;
                                    if (value == 0) {
                                      return Container(
                                        width: double.maxFinite,
                                        height: 150,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                      );
                                    } else {
                                      return const SizedBox(height: 16);
                                    }
                                  }),
                                ),
                              );
                            } else if (listState.status == StateStatus.failed) {
                              return ErrorPlaceholderWidget(
                                onClickButton: () {
                                  context.read<CharacterProvider>().fetchListCharacter(
                                    loadMore: true,
                                  );
                                },
                              );
                            }
                          }

                          return CharacterCardWidget(
                            data: listState.data[index],
                            onTap: () {
                              context.push("detail/${listState.data[index].id}");
                            },
                          );
                        },
                        separatorBuilder: (context, index) => SizedBox(height: 8),
                      );
                    }
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
