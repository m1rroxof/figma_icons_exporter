import 'package:dio/dio.dart';
import 'package:figma_icons_exporter/src/api/models/figma_file.dart';
import 'package:figma_icons_exporter/src/core/consts.dart';
import 'package:figma_icons_exporter/src/core/result.dart';

class FigmaApiClient {
  factory FigmaApiClient({required Dio dio, required String accessToken}) {
    return _instance ??= FigmaApiClient._(dio: dio, accessToken: accessToken);
  }

  FigmaApiClient._({required Dio dio, required String accessToken})
    : _dio = dio,
      _accessToken = accessToken;

  static FigmaApiClient? _instance;

  final Dio _dio;
  final String _accessToken;

  Future<Result<FigmaFile, Exception>> getFileNodes({
    required String fileKey,
    required String nodeId,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/files/$fileKey/nodes',
        queryParameters: {'ids': nodeId, 'depth': 2},
        options: Options(headers: {Consts.figmaToken: _accessToken}),
      );

      return success(FigmaFile.fromJson(response.data!));
    } on Exception catch (e) {
      return failure(e);
    }
  }

  Future<Result<Map<String, String?>, Exception>> getImages({
    required String fileKey,
    required List<String> nodeIds,
    required String format,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/images/$fileKey',
        queryParameters: {'ids': nodeIds.join(','), 'format': format},
        options: Options(headers: {Consts.figmaToken: _accessToken}),
      );

      final imagesData = response.data!['images'] as Map<String, dynamic>;
      final images = Map<String, String?>.from(imagesData);
      return success(images);
    } on Exception catch (e) {
      return failure(e);
    }
  }

  Future<Result<String, Exception>> downloadImage({
    required String url,
    required String pathToSave,
  }) async {
    try {
      await _dio.downloadUri(
        Uri.parse(url),
        pathToSave,
        options: Options(headers: {Consts.figmaToken: _accessToken}),
      );

      return success(pathToSave);
    } on Exception catch (e) {
      return failure(e);
    }
  }
}
