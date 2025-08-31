// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'figma_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FigmaNode _$FigmaNodeFromJson(Map<String, dynamic> json) => _FigmaNode(
  id: json['id'] as String,
  name: json['name'] as String,
  type: $enumDecode(
    _$FigmaNodeTypeEnumMap,
    json['type'],
    unknownValue: FigmaNodeType.unknown,
  ),
  childrenById: _parseChildrenToMap(json['children'] as List?),
);

const _$FigmaNodeTypeEnumMap = {
  FigmaNodeType.unknown: 'UNKNOWN',
  FigmaNodeType.document: 'DOCUMENT',
  FigmaNodeType.canvas: 'CANVAS',
  FigmaNodeType.frame: 'FRAME',
  FigmaNodeType.group: 'GROUP',
  FigmaNodeType.transformGroup: 'TRANSFORM_GROUP',
  FigmaNodeType.section: 'SECTION',
  FigmaNodeType.vector: 'VECTOR',
  FigmaNodeType.booleanOperation: 'BOOLEAN_OPERATION',
  FigmaNodeType.star: 'STAR',
  FigmaNodeType.line: 'LINE',
  FigmaNodeType.ellipse: 'ELLIPSE',
  FigmaNodeType.regularPolygon: 'REGULAR_POLYGON',
  FigmaNodeType.rectangle: 'RECTANGLE',
  FigmaNodeType.table: 'TABLE',
  FigmaNodeType.tableCell: 'TABLE_CELL',
  FigmaNodeType.text: 'TEXT',
  FigmaNodeType.textPath: 'TEXT_PATH',
  FigmaNodeType.slice: 'SLICE',
  FigmaNodeType.component: 'COMPONENT',
  FigmaNodeType.componentSet: 'COMPONENT_SET',
  FigmaNodeType.instance: 'INSTANCE',
  FigmaNodeType.sticky: 'STICKY',
  FigmaNodeType.shapeWithText: 'SHAPE_WITH_TEXT',
  FigmaNodeType.connector: 'CONNECTOR',
  FigmaNodeType.washiType: 'WASHI_TYPE',
};
