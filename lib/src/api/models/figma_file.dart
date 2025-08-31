import 'package:figma_icons_exporter/src/api/models/figma_node.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'figma_file.freezed.dart';
part 'figma_file.g.dart';

@Freezed(toJson: false, fromJson: true)
abstract class FigmaFile with _$FigmaFile {
  const factory FigmaFile({
    required String name,
    required DateTime lastModified,
    @JsonKey(name: 'nodes', fromJson: _parseDocumentNode)
    required FigmaNode documentNode,
  }) = _FigmaFile;

  const FigmaFile._();

  factory FigmaFile.fromJson(Map<String, dynamic> json) =>
      _$FigmaFileFromJson(json);
}

FigmaNode _parseDocumentNode(Map<String, dynamic> nodesMap) {
  final nodeData = nodesMap.values.first as Map<String, dynamic>;
  final documentData = nodeData['document'] as Map<String, dynamic>;
  return FigmaNode.fromJson(documentData);
}
