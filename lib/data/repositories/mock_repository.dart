import 'package:pmu_labworks/data/repositories/api_interface.dart';

import '../../domain/models/movie_data.dart';

class MockRepository extends ApiInterface {
  @override
  Future<List<MovieData>?> loadData() async {
    return [
      MovieData(
        title: "Бумер",
        description:
            "По ночным улицам Москвы уходит от погони черный BMW. Цепь роковых событий с разборками и стрельбой поставила четырех друзей вне закона. В жизни без правил им нет пути назад, а чёрный бумер, мощный и надежный, уносит их всё дальше от Москвы, в шальную и безжалостную глушь русских дорог.",
        imageUrl:
            "https://avatars.mds.yandex.net/i?id=221c4172081b414d1688ddfc6c5e5c85_l-5425024-images-thumbs&n=13",
      ),
      MovieData(
        title: "Bibzyan",
        description: "Из клетки вышла одна бибизьяна...",
        imageUrl:
            "https://avatars.mds.yandex.net/i?id=eeaf22011f8c07976795a01b40f431b0f42c8f43-5100713-images-thumbs&n=13",
      ),
      MovieData(
        title: "Матрица",
        description:
            "Жизнь Томаса Андерсона разделена на две части: днём он — самый обычный офисный работник, получающий нагоняи от начальства, а ночью превращается в хакера по имени Нео, и нет места в сети, куда он бы не смог проникнуть. Но однажды всё меняется. Томас узнаёт ужасающую правду о реальности",
        imageUrl:
            "https://static.wikia.nocookie.net/matrix/images/5/56/The_Matrix_digital_release_cover.jpg/revision/latest/scale-to-width-down/1200?cb=20210908111245",
      ),
    ];
  }
}
