import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:dio/dio.dart';
import 'package:figma_icons_exporter/src/api/figma_api_client.dart';
import 'package:figma_icons_exporter/src/commands/configs/figma_command_config.dart';
import 'package:figma_icons_exporter/src/core/consts.dart';
import 'package:mason_logger/mason_logger.dart';

class FigmaCommand extends Command<int> {
  factory FigmaCommand({
    required Logger logger,
    required Dio dio,
    required FigmaCommandConfig config,
  }) => FigmaCommand._(logger: logger, dio: dio, config: config);

  FigmaCommand._({
    required Logger logger,
    required Dio dio,
    required FigmaCommandConfig config,
  }) : _logger = logger,
       _dio = dio,
       _config = config {
    _configureArguments();
    _config.configureArguments(argParser);
  }

  final Logger _logger;
  final Dio _dio;
  final FigmaCommandConfig _config;

  @override
  String get name => _config.commandName;

  @override
  String get description => _config.commandDescription;

  @override
  @override
  Future<int> run() async {
    try {
      final accessToken = _parseAccessToken();
      if (accessToken == null) {
        _logger.err('Failed to get access token');
        return ExitCode.usage.code;
      }

      final options = _parseFigmaOptions();
      if (options == null) {
        _logger.err('Failed to parse figma options');
        return ExitCode.usage.code;
      }

      final apiClient = FigmaApiClient(dio: _dio, accessToken: accessToken);
      return await _config.execute(
        options: options,
        argResults: argResults!,
        logger: _logger,
        apiClient: apiClient,
      );
    } on Exception {
      return ExitCode.software.code;
    }
  }

  void _configureArguments() {
    argParser
      ..addSeparator('Figma personal access token')
      ..addOption(
        'access-token',
        abbr: 't',
        aliases: ['t'],
        help: 'Figma personal access token',
      )
      ..addSeparator('Figma document url')
      ..addOption(
        'url',
        abbr: 'u',
        aliases: ['u'],
        help: 'Figma document url',
        valueHelp:
            'https://www.figma.com/design/hRLOoLglrt9freSRAxEtpQx/FileName?node-id=3-2747',
      );
  }

  String? _parseAccessToken() {
    var accessToken =
        argResults!.option('access-token') ??
        Platform.environment[Consts.figmaToken];

    if (accessToken == null || accessToken.trim().isEmpty) {
      accessToken = _logger.prompt('Enter your Figma personal access token');
    }

    return accessToken.trim().isEmpty ? null : accessToken.trim();
  }

  FigmaOptions? _parseFigmaOptions() {
    final url =
        argResults!.option('url') ??
        _logger.prompt('Enter your Figma document url');

    if (url.trim().isEmpty) {
      return null;
    }

    final uri = Uri.tryParse(url);
    if (uri == null) {
      return null;
    }

    final isValidUrl =
        uri.origin == Consts.figmaOrigin &&
        uri.pathSegments.length >= 2 &&
        uri.pathSegments[1].isNotEmpty &&
        uri.queryParameters.containsKey('node-id') &&
        uri.queryParameters['node-id']!.isNotEmpty;

    return isValidUrl
        ? (
            fileKey: uri.pathSegments[1],
            nodeId: uri.queryParameters['node-id']!,
            url: url,
          )
        : null;
  }
}
