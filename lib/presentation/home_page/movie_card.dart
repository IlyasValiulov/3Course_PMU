part of "home_page.dart";

typedef OnLikeCallback = void Function(String? id, String title, bool isLiked)?;

class MovieCard extends StatelessWidget {
  final MovieData movie;
  final OnLikeCallback onLike;
  final VoidCallback? onTap;
  final bool isLiked;
  final String? id;

  const MovieCard({super.key, required this.movie, this.onLike, this.onTap, this.id, this.isLiked = false,});

   @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400, width: 1),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        movie.title,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 28.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () => onLike?.call(movie.id, movie.title, isLiked),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: isLiked
                            ? const Icon(
                                Icons.favorite,
                                size: 34.0,
                                color: Colors.redAccent,
                                key: ValueKey<int>(0),
                              )
                            : const Icon(
                                Icons.favorite_border,
                                size: 34.0,
                                key: ValueKey<int>(1),
                              ),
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
                      style: TextStyle(fontSize: 15.0),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
