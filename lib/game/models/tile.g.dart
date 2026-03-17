// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TileImpl _$$TileImplFromJson(Map<String, dynamic> json) => _$TileImpl(
  value: (json['value'] as num).toInt(),
  row: (json['row'] as num).toInt(),
  col: (json['col'] as num).toInt(),
  isNew: json['isNew'] as bool? ?? false,
  isMerged: json['isMerged'] as bool? ?? false,
  id: json['id'] as String?,
);

Map<String, dynamic> _$$TileImplToJson(_$TileImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'row': instance.row,
      'col': instance.col,
      'isNew': instance.isNew,
      'isMerged': instance.isMerged,
      'id': instance.id,
    };

_$PositionImpl _$$PositionImplFromJson(Map<String, dynamic> json) =>
    _$PositionImpl(
      row: (json['row'] as num).toInt(),
      col: (json['col'] as num).toInt(),
    );

Map<String, dynamic> _$$PositionImplToJson(_$PositionImpl instance) =>
    <String, dynamic>{'row': instance.row, 'col': instance.col};
