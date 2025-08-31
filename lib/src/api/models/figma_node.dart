import 'package:figma_icons_exporter/src/api/models/figma_node_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'figma_node.freezed.dart';
part 'figma_node.g.dart';

@Freezed(toJson: false, fromJson: true)
abstract class FigmaNode with _$FigmaNode {
  const factory FigmaNode({
    required String id,
    required String name,
    @JsonKey(unknownEnumValue: FigmaNodeType.unknown)
    required FigmaNodeType type,
    @JsonKey(name: 'children', fromJson: _parseChildrenToMap)
    required Map<String, FigmaNode> childrenById,
  }) = _FigmaNode;

  const FigmaNode._();

  factory FigmaNode.fromJson(Map<String, dynamic> json) =>
      _$FigmaNodeFromJson(json);

  String get requestId => id.replaceAll(':', '-');

  String get fileName => name
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\s-]'), '')
      .replaceAll(RegExp(r'\s+'), '_')
      .replaceAll('-', '_');
}

Map<String, FigmaNode> _parseChildrenToMap(List<dynamic>? childrenList) {
  if (childrenList == null || childrenList.isEmpty) {
    return {};
  }

  final result = <String, FigmaNode>{};
  for (final childJson in childrenList) {
    final child = FigmaNode.fromJson(childJson as Map<String, dynamic>);
    result[child.id] = child;
  }
  return result;
}
