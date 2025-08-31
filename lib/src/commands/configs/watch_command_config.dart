import 'dart:async';

import 'package:args/args.dart';
import 'package:figma_icons_exporter/src/api/figma_api_client.dart';
import 'package:figma_icons_exporter/src/commands/configs/figma_command_config.dart';
import 'package:mason_logger/mason_logger.dart';

class WatchCommandConfig implements FigmaCommandConfig {
  @override
  String get commandName => 'watch';

  @override
  String get commandDescription => 'Watch for changes in the Figma file';

  @override
  void configureArguments(ArgParser argParser) {
    argParser
      ..addSeparator('Interval in hours')
      ..addOption(
        'interval',
        abbr: 'i',
        help: 'Interval in hours',
        defaultsTo: '12',
      );
  }

  @override
  Future<int> execute({
    required FigmaOptions options,
    required ArgResults argResults,
    required Logger logger,
    required FigmaApiClient apiClient,
  }) async {
    final startTime = DateTime.now();
    final interval = int.tryParse(argResults.option('interval') ?? '12') ?? 12;

    while (true) {
      logger.info('⏰ Checking for changes... ${DateTime.now()}');

      final result = await apiClient.getFileNodes(
        fileKey: options.fileKey,
        nodeId: options.nodeId,
      );

      final file = result.getOrElse(() {
        logger.err('❌ Failed to get file nodes');
        return null;
      });

      if (file == null) continue;

      if (file.lastModified.isAfter(startTime)) {
        logger.warn(
          '🎉 HEEEEEEEEEYYYYYYY, MAAAN, CHANGES DETECTED in the Figma file!',
        );
        return ExitCode.success.code;
      }

      logger.success('🎉 No changes detected');
      await Future.delayed(Duration(seconds: interval), () {});
    }
  }
}
