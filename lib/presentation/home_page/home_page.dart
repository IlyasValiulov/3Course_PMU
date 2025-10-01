import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pmu_labworks/domain/models/movie_data.dart';

import '../movie_page/movie_page.dart';

part 'movie_card.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  final movieList = <MovieData>[
    MovieData(
      title: "Бумер",
      description: "По ночным улицам Москвы уходит от погони черный BMW. Цепь роковых событий с разборками и стрельбой поставила четырех друзей вне закона. В жизни без правил им нет пути назад, а чёрный бумер, мощный и надежный, уносит их всё дальше от Москвы, в шальную и безжалостную глушь русских дорог.",
      imageUrl: "https://avatars.mds.yandex.net/i?id=221c4172081b414d1688ddfc6c5e5c85_l-5425024-images-thumbs&n=13",
    ),
    MovieData(
      title: "Bibzyan",
      description: "Из клетки вышла одна бибизьяна...",
      imageUrl: "https://avatars.mds.yandex.net/i?id=eeaf22011f8c07976795a01b40f431b0f42c8f43-5100713-images-thumbs&n=13",
    ),
    MovieData(
      title: "Матрица",
      description: "Жизнь Томаса Андерсона разделена на две части: днём он — самый обычный офисный работник, получающий нагоняи от начальства, а ночью превращается в хакера по имени Нео, и нет места в сети, куда он бы не смог проникнуть. Но однажды всё меняется. Томас узнаёт ужасающую правду о реальности",
      imageUrl: "https://static.wikia.nocookie.net/matrix/images/5/56/The_Matrix_digital_release_cover.jpg/revision/latest/scale-to-width-down/1200?cb=20210908111245",
    ),
  ];

  @override
  State<HomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Коллекция фильмов'),
      ),
      body: ListView.builder(
        itemCount: widget.movieList.length,
        itemBuilder: (context, index) {
          final movie = widget.movieList[index];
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
      ),
    );
  }


  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          'Фильм "$title" ${isLiked ? 'добавлен в избранное' : 'убран из избранного'}',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        backgroundColor: Colors.white,
        duration: const Duration(milliseconds: 1500),
      ));
    });
  }
}
