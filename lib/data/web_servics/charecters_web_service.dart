import 'package:compleate_project/constsnt/strings.dart';
import 'package:compleate_project/data/models/characters_model.dart';
import 'package:dio/dio.dart';

class CharectersWebService {
  late Dio dio;

  CharectersWebService() {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(seconds: 20),
      receiveDataWhenStatusError: true,
      receiveTimeout: Duration(seconds: 20),
    );
    dio = Dio(options);
  }
  Future<List<dynamic>> getAllCharacter() async {
    try {
      Response response = await dio.get('character');
      List<dynamic> data = response.data['results'];
      List<CharacterModel> charrctersList = [];
      for (int i = 0; i < data.length; i++) {
        charrctersList.add(CharacterModel.fromJson(data[i]));
      }
      return charrctersList;
    } on Exception catch (e) {
      print(e.toString());
      return [];
    }
  }
}
