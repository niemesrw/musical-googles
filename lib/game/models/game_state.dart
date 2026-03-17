import 'package:freezed_annotation/freezed_annotation.dart';
import 'tile.dart';

part 'game_state.freezed.dart';
part 'game_state.g.dart';

enum GameStatus { playing, gameOver, won }

enum Direction { up, down, left, right }

@freezed
class GameState with _$GameState {
  const factory GameState({
    @Default([]) List<List<Tile?>> board,
    @Default(0) int score,
    @Default(0) int bestScore,
    @Default(GameStatus.playing) GameStatus status,
    @Default(false) bool canUndo,
    @Default([]) List<Tile> previousBoard,
  }) = _GameState;

  factory GameState.fromJson(Map<String, dynamic> json) => _$GameStateFromJson(json);
}

extension GameStateExtension on GameState {
  bool get isEmpty {
    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 4; j++) {
        if (board[i][j] != null) {
          return false;
        }
      }
    }
    return true;
  }

  bool get isFull {
    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 4; j++) {
        if (board[i][j] == null) {
          return false;
        }
      }
    }
    return true;
  }

  List<Tile> get allTiles {
    final tiles = <Tile>[];
    for (int i = 0; i < 4; i++) {
      for (int j = 0; j < 4; j++) {
        final tile = board[i][j];
        if (tile != null) {
          tiles.add(tile);
        }
      }
    }
    return tiles;
  }
}