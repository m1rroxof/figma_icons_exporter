import 'package:args/args.dart';
import 'package:figma_icons_exporter/src/api/figma_api_client.dart';
import 'package:mason_logger/mason_logger.dart';

typedef FigmaOptions = ({String fileKey, String nodeId, String url});

abstract class FigmaCommandConfig {
  String get commandName;

  String get commandDescription;

  void configureArguments(ArgParser argParser);

  Future<int> execute({
    required FigmaOptions options,
    required ArgResults argResults,
    required Logger logger,
    required FigmaApiClient apiClient,
  });
}
