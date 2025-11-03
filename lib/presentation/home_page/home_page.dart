import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmu_labworks/components/extensions/context_x.dart';
import 'package:pmu_labworks/domain/models/movie_data.dart';
import 'package:pmu_labworks/presentation/locale_bloc/locale_bloc.dart';
import 'package:pmu_labworks/presentation/locale_bloc/locale_state.dart';

import '../../components/utils/debounce.dart';
import '../common/svg_objects.dart';
import '../locale_bloc/locale_events.dart';
import '../movie_page/movie_page.dart';
import 'bloc/bloc.dart';
import 'bloc/events.dart';
import 'bloc/state.dart';
import 'like_bloc/like_bloc.dart';
import 'like_bloc/like_event.dart';
import 'like_bloc/like_state.dart';

part 'movie_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    SvgObjects.init();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(const HomeLoadDataEvent());
      context.read<LikeBloc>().add(const LoadLikesEvent());
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: Column(
          children: [
            _buildLanguageSwitcher(),
            Padding(
              padding: const EdgeInsets.all(12),
              child: CupertinoSearchTextField(
                controller: searchController,
                placeholder: context.locale.search,
                onChanged: (search) {
                  Debounce.run(
                    () => context.read<HomeBloc>().add(
                      HomeLoadDataEvent(search: search),
                    ),
                  );
                },
              ),
            ),

            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) => state.isLoading
                  ? const CircularProgressIndicator()
                  : BlocBuilder<LikeBloc, LikeState>(
                builder: (context, likeState) {
                  return Expanded(
                    child: RefreshIndicator(
                      onRefresh: _onRefresh,
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: state.data?.length ?? 0,
                        itemBuilder: (context, index) {
                          final data = state.data?[index];
                          return data != null
                              ? MovieCard(
                            movie: data,
                            onLike: _onLike,
                            onTap: () => _navToDetails(context, data),
                            isLiked: likeState.likedIds?.contains(data.id) == true,
                          )
                              : const SizedBox.shrink();
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onRefresh() {
    context.read<HomeBloc>().add(
      HomeLoadDataEvent(search: searchController.text),
    );
    return Future.value(null);
  }

  void _navToDetails(BuildContext context, MovieData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => MoviePage(data)),
    );
  }

  void _onLike(String? id, String title, bool isLiked) {
    print('Like tapped: id=$id, title=$title, isLiked=$isLiked');
    if (id != null) {
      context.read<LikeBloc>().add(ChangeLikeEvent(id));
      _showSnackBar(context, title, !isLiked);
    }
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isLiked
                ? context.locale.liked
                : context.locale.disliked,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          backgroundColor: Colors.orangeAccent,
          duration: const Duration(seconds: 1),
        ),
      );
    });
  }

  Widget _buildLanguageSwitcher() {
    return Align(
      alignment: Alignment.centerRight,
      child: BlocBuilder<LocaleBloc, LocaleState>(
        builder: (context, state) {
          final isRussian = state.currentLocale.languageCode == 'ru';
          return GestureDetector(
            onTap: () =>
                context.read<LocaleBloc>().add(const ChangeLocaleEvent()),
            child: Container(
              width: 50,
              height: 50,
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Center(
                child: Text(
                  isRussian ? 'RU' : 'EN',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  }
