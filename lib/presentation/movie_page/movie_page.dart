import 'package:flutter/material.dart';
import 'package:pmu_labworks/domain/models/movie_data.dart';

class MoviePage extends StatelessWidget {
  final MovieData movie;
  final unavailable = 'К сожалению, фильм недоступен';

  const MoviePage(this.movie, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
          margin: EdgeInsets.only(top: 20.0, left: 10.0, right: 10.0),
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

                Container(
                  margin: EdgeInsets.only(bottom: 20.0),
                  child: Image.network(
                    movie.imageUrl!,
                    width: 500,
                    height: 450,
                    fit: BoxFit.fill,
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

                Container(
                  margin: EdgeInsets.only(top: 40.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          unavailable,
                          softWrap: true,
                          style: TextStyle(
                            fontSize: 20.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
    );
  }
}