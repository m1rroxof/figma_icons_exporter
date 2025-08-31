// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'figma_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FigmaFile _$FigmaFileFromJson(Map<String, dynamic> json) => _FigmaFile(
  name: json['name'] as String,
  lastModified: DateTime.parse(json['lastModified'] as String),
  documentNode: _parseDocumentNode(json['nodes'] as Map<String, dynamic>),
);
