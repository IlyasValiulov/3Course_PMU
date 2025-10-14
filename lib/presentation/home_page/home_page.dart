import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pmu_labworks/data/repositories/kinopoisk_repository.dart';
import 'package:pmu_labworks/domain/models/movie_data.dart';

import '../movie_page/movie_page.dart';

part 'movie_card.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<HomePage> {
  Future<List<MovieData>?>? _movieList;
  final TextEditingController searchController = TextEditingController();
  final repo = KinopoiskRepository();

  @override
  void initState() {
    super.initState();
    _movieList = repo.loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CupertinoSearchTextField(
          controller: searchController,
          placeholder: 'Поиск фильмов...',
          onSubmitted: (value) {
            setState(() {
              _movieList = repo.loadData(q: value);
            });
          },
        ),
      ),
      body: FutureBuilder<List<MovieData>?>(
        future: _movieList,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Ошибка: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data == null || snapshot.data!.isEmpty) {
            return const Center(child: Text('Нет фильмов'));
          }

          final movieList = snapshot.data!;

          return ListView.builder(
            itemCount: movieList.length,
            itemBuilder: (context, index) {
              final movie = movieList[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (context) => MoviePage(movie)),
                  );
                },
                child: MovieCard(
                  movie: movie,
                  onLike: (String title, bool isLiked) =>
                      _showSnackBar(context, title, isLiked),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isLiked ? 'Добавлен в избранное: $title' : 'Удален из избранного: $title'),
      ),
    );
  }
}
