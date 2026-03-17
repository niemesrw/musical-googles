import 'package:freezed_annotation/freezed_annotation.dart';

part 'tile.freezed.dart';
part 'tile.g.dart';

@freezed
class Tile with _$Tile {
  const factory Tile({
    required int value,
    required int row,
    required int col,
    @Default(false) bool isNew,
    @Default(false) bool isMerged,
    String? id,
  }) = _Tile;

  factory Tile.fromJson(Map<String, dynamic> json) => _$TileFromJson(json);
}

@freezed
class Position with _$Position {
  const factory Position({
    required int row,
    required int col,
  }) = _Position;

  factory Position.fromJson(Map<String, dynamic> json) => _$PositionFromJson(json);
}