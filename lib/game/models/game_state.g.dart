// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GameStateImpl _$$GameStateImplFromJson(Map<String, dynamic> json) =>
    _$GameStateImpl(
      board:
          (json['board'] as List<dynamic>?)
              ?.map(
                (e) => (e as List<dynamic>)
                    .map(
                      (e) => e == null
                          ? null
                          : Tile.fromJson(e as Map<String, dynamic>),
                    )
                    .toList(),
              )
              .toList() ??
          const [],
      score: (json['score'] as num?)?.toInt() ?? 0,
      bestScore: (json['bestScore'] as num?)?.toInt() ?? 0,
      status:
          $enumDecodeNullable(_$GameStatusEnumMap, json['status']) ??
          GameStatus.playing,
      canUndo: json['canUndo'] as bool? ?? false,
      previousBoard:
          (json['previousBoard'] as List<dynamic>?)
              ?.map((e) => Tile.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$GameStateImplToJson(_$GameStateImpl instance) =>
    <String, dynamic>{
      'board': instance.board,
      'score': instance.score,
      'bestScore': instance.bestScore,
      'status': _$GameStatusEnumMap[instance.status]!,
      'canUndo': instance.canUndo,
      'previousBoard': instance.previousBoard,
    };

const _$GameStatusEnumMap = {
  GameStatus.playing: 'playing',
  GameStatus.gameOver: 'gameOver',
  GameStatus.won: 'won',
};
