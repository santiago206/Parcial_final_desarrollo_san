import 'package:dio/dio.dart';
import 'package:tecnar_wsp/domain/entities/message.dart';

class GetYesNoAnswer {
  final _dio = Dio();

  // Reemplaza con tu API Key de https://developers.giphy.com/
  static const _giphyApiKey = 'VVNPgVjVw2SkFUyAUtbUK4YA1vVHF9Rl';

  static const _tags = {
    'yes': 'yes',
    'no': 'no',
    'maybe': 'maybe',
  };

  Future<Message> getAnswer() async {
    // 1. Obtener respuesta yes/no
    final yesNoResponse = await _dio.get('https://yesno.wtf/api');
    final String answer = yesNoResponse.data['answer']; // yes | no | maybe

    // 2. Buscar gif en Giphy según la respuesta
    final tag = _tags[answer] ?? 'yes';
    final giphyResponse = await _dio.get(
      'https://api.giphy.com/v1/gifs/random',
      queryParameters: {
        'api_key': _giphyApiKey,
        'tag': tag,
        'rating': 'g',
      },
    );

    final imageUrl =
        giphyResponse.data['data']['images']['downsized']['url'] as String;
    final answerText = answer == 'yes'
        ? 'Si'
        : answer == 'no'
            ? 'No'
            : 'Tal vez';

    return Message(
      text: answerText,
      fromWho: FromWho.hers,
      imageUrl: imageUrl,
    );
  }
}
