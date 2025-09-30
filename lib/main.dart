import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
      ),
      home: MovieList(),
    );
  }
}

class MovieList extends StatelessWidget {
  MovieList({super.key});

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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Коллекция фильмов'),
      ),
      body: ListView(
        children: movieList.map((movie) => MovieCard(movie: movie)).toList(),
      ),
    );
  }
}

class MovieData {
  String title;
  String? description;
  String? imageUrl;

  MovieData({
    required this.title,
    this.description,
    this.imageUrl,
  });
}

class MovieCard extends StatelessWidget {
  final MovieData movie;

  const MovieCard({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade400,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.only(top: 20.0, left: 10.0, right: 10.0),
      padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              movie.imageUrl!,
              width: 500,
              height: 450,
              fit: BoxFit.fill,
            ),

            Container(
              margin: EdgeInsets.only(top: 10.0, bottom: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: TextStyle(
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: Text(
                    movie.description!,
                    softWrap: true,
                    style: TextStyle(
                      fontSize: 15.0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
