import 'dart:io';

import 'package:args/args.dart';
import 'package:collection/collection.dart';
import 'package:figma_icons_exporter/src/api/figma_api_client.dart';
import 'package:figma_icons_exporter/src/api/models/figma_node_type.dart';
import 'package:figma_icons_exporter/src/commands/configs/figma_command_config.dart';
import 'package:figma_icons_exporter/src/core/consts.dart';
import 'package:mason/mason.dart';

enum _IconFormat {
  svg,
  png,
  jpg;

  static _IconFormat fromName(String? name) =>
      _IconFormat.values.firstWhereOrNull((e) => e.name == name) ??
      _IconFormat.svg;
}

class ExportCommandConfig implements FigmaCommandConfig {
  @override
  String get commandName => 'export';

  @override
  String get commandDescription =>
      'A export sub command that exports icons for '
      'provided document url';

  @override
  void configureArguments(ArgParser argParser) {
    argParser
      ..addSeparator('Icon format')
      ..addOption(
        'icon-format',
        abbr: 'f',
        help: 'Icon format',
        valueHelp: _IconFormat.values.map((e) => e.name).join(', '),
        allowed: _IconFormat.values.map((e) => e.name).toList(),
        defaultsTo: _IconFormat.svg.name,
      );
  }

  @override
  Future<int> execute({
    required ArgResults argResults,
    required FigmaOptions options,
    required Logger logger,
    required FigmaApiClient apiClient,
  }) async {
    final iconFormat = _IconFormat.fromName(argResults.option('icon-format'));
    final result = await apiClient.getFileNodes(
      fileKey: options.fileKey,
      nodeId: options.nodeId,
    );
    final file = result.getOrElse(
      () {
        logger.err('Failed to get file nodes');
        return null;
      },
    );
    if (file == null) {
      return ExitCode.software.code;
    }

    final iconNodesIds = file.documentNode.childrenById.values
        .where(
          (node) =>
              node.type == FigmaNodeType.instance ||
              node.type == FigmaNodeType.component,
        )
        .map((node) => node.requestId)
        .toList();
    final imagesResponse = await apiClient.getImages(
      fileKey: options.fileKey,
      nodeIds: iconNodesIds,
      format: iconFormat.name,
    );
    final imagesByNodeId = imagesResponse.getOrElse(
      () {
        logger.err('Failed to generate icons');
        return null;
      },
    );
    if (imagesByNodeId == null) {
      return ExitCode.software.code;
    }

    final masonIconProps = <Map<String, dynamic>>[];
    for (final entry in imagesByNodeId.entries) {
      if (entry.value == null) {
        continue;
      }
      final iconNode = file.documentNode.childrenById[entry.key];
      if (iconNode == null) {
        continue;
      }

      final iconPath =
          '${Consts.baseIconsPath}/${file.documentNode.fileName}/'
          '${iconNode.fileName}.${iconFormat.name}';
      logger.info('Downloading icon to $iconPath');
      final result = await apiClient.downloadImage(
        url: entry.value!,
        pathToSave: './$iconPath',
      );
      final downloadedIconPath = result.getOrElse(
        () {
          logger.err('Failed to download icon');
          return null;
        },
      );
      if (downloadedIconPath == null) {
        continue;
      }
      masonIconProps.add({
        'name': iconNode.fileName,
        'path': iconPath,
      });
      logger.success('✅ Icon downloaded to $downloadedIconPath');
    }

    await _generateDartFile(
      figmaDocumentUrl: options.url,
      folderName: file.documentNode.fileName,
      logger: logger,
      icons: masonIconProps,
    );

    return ExitCode.success.code;
  }

  Future<void> _generateDartFile({
    required String figmaDocumentUrl,
    required String folderName,
    required Logger logger,
    required List<Map<String, dynamic>> icons,
  }) async {
    final generator = await MasonGenerator.fromBrick(Brick.path('brick'));

    final target = DirectoryGeneratorTarget(Directory.current);
    final vars = <String, dynamic>{
      'class_name': folderName,
      'figma_document_url': figmaDocumentUrl,
      'generated_date': DateTime.now().toIso8601String(),
      'icons': icons,
    };

    await generator.generate(target, vars: vars, logger: logger);

    logger.success('✅ Generated Dart file using Mason template');
  }
}
