import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pmu_labworks/domain/models/movie_data.dart';

import '../../components/utils/debounce.dart';
import '../movie_page/movie_page.dart';
import 'bloc/bloc.dart';
import 'bloc/events.dart';
import 'bloc/state.dart';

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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(const HomeLoadDataEvent());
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
            Padding(
              padding: const EdgeInsets.all(12),
              child: CupertinoSearchTextField(
                controller: searchController,
                placeholder: 'Поиск фильмов...',
                onChanged: (search) {
                  Debounce.run(() => context.read<HomeBloc>().add(HomeLoadDataEvent(search: search)));
                },
              ),
            ),
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) => state.isLoading
                  ? const CircularProgressIndicator()
                  : Expanded(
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
                        onLike: (title, isLiked) => _showSnackBar(context, title, isLiked),
                        onTap: () => _navToDetails(context, data),
                      )
                      : const SizedBox.shrink();
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onRefresh() {
    context.read<HomeBloc>().add(HomeLoadDataEvent(search: searchController.text));
    return Future.value(null);
  }

  void _navToDetails(BuildContext context, MovieData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(builder: (context) => MoviePage(data)),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          isLiked ? 'Добавлен в избранное: $title' : 'Удален из избранного: $title',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        backgroundColor: Colors.orangeAccent,
        duration: const Duration(seconds: 1),
      ));
    });
  }
}
