import 'dart:math';
import '../models/game_state.dart';
import '../models/tile.dart';

class GameLogic {
  static const int gridSize = 4;
  static final Random _random = Random();
  static int _tileIdCounter = 0;

  static GameState initializeGame() {
    final board = List.generate(
      gridSize,
      (i) => List.generate(gridSize, (j) => null),
    );
    
    final newState = GameState(board: board);
    return addRandomTile(addRandomTile(newState));
  }

  static GameState addRandomTile(GameState state) {
    if (state.isFull) return state;

    final emptyPositions = <Position>[];
    for (int i = 0; i < gridSize; i++) {
      for (int j = 0; j < gridSize; j++) {
        if (state.board[i][j] == null) {
          emptyPositions.add(Position(row: i, col: j));
        }
      }
    }

    if (emptyPositions.isEmpty) return state;

    final position = emptyPositions[_random.nextInt(emptyPositions.length)];
    final value = _random.nextDouble() < 0.9 ? 2 : 4;
    
    final newBoard = List.generate(
      gridSize,
      (i) => List.generate(gridSize, (j) => state.board[i][j]),
    );
    
    newBoard[position.row][position.col] = Tile(
      value: value,
      row: position.row,
      col: position.col,
      isNew: true,
      id: 'tile_${_tileIdCounter++}',
    );

    return state.copyWith(board: newBoard);
  }

  static GameState move(GameState state, Direction direction) {
    if (state.status != GameStatus.playing) return state;

    final newBoard = List.generate(
      gridSize,
      (i) => List.generate(gridSize, (j) => state.board[i][j]),
    );

    int newScore = state.score;
    bool hasMoved = false;

    switch (direction) {
      case Direction.left:
        for (int i = 0; i < gridSize; i++) {
          final result = _slideAndMergeRow(newBoard[i]);
          if (result.moved) hasMoved = true;
          newScore += result.scoreGained;
          newBoard[i] = result.tiles;
        }
        break;
      case Direction.right:
        for (int i = 0; i < gridSize; i++) {
          final reversed = newBoard[i].reversed.toList();
          final result = _slideAndMergeRow(reversed);
          if (result.moved) hasMoved = true;
          newScore += result.scoreGained;
          newBoard[i] = result.tiles.reversed.toList();
        }
        break;
      case Direction.up:
        for (int j = 0; j < gridSize; j++) {
          final column = List.generate(gridSize, (i) => newBoard[i][j]);
          final result = _slideAndMergeRow(column);
          if (result.moved) hasMoved = true;
          newScore += result.scoreGained;
          for (int i = 0; i < gridSize; i++) {
            newBoard[i][j] = result.tiles[i];
          }
        }
        break;
      case Direction.down:
        for (int j = 0; j < gridSize; j++) {
          final column = List.generate(gridSize, (i) => newBoard[i][j]);
          final reversed = column.reversed.toList();
          final result = _slideAndMergeRow(reversed);
          if (result.moved) hasMoved = true;
          newScore += result.scoreGained;
          final newColumn = result.tiles.reversed.toList();
          for (int i = 0; i < gridSize; i++) {
            newBoard[i][j] = newColumn[i];
          }
        }
        break;
    }

    if (!hasMoved) return state;

    // Update tile positions
    for (int i = 0; i < gridSize; i++) {
      for (int j = 0; j < gridSize; j++) {
        if (newBoard[i][j] != null) {
          newBoard[i][j] = newBoard[i][j]!.copyWith(
            row: i,
            col: j,
            isNew: false,
            isMerged: false,
          );
        }
      }
    }

    final newState = state.copyWith(
      board: newBoard,
      score: newScore,
      bestScore: max(state.bestScore, newScore),
    );

    final stateWithNewTile = addRandomTile(newState);
    final gameStatus = _checkGameStatus(stateWithNewTile);

    return stateWithNewTile.copyWith(status: gameStatus);
  }

  static GameState resetGame(GameState state) {
    return initializeGame().copyWith(bestScore: state.bestScore);
  }

  static _SlideResult _slideAndMergeRow(List<Tile?> row) {
    final nonNullTiles = row.where((tile) => tile != null).cast<Tile>().toList();
    final newRow = List<Tile?>.filled(gridSize, null);
    
    int scoreGained = 0;
    bool moved = false;
    int writeIndex = 0;

    for (int i = 0; i < nonNullTiles.length; i++) {
      final currentTile = nonNullTiles[i];
      
      if (i < nonNullTiles.length - 1 && 
          currentTile.value == nonNullTiles[i + 1].value) {
        // Merge tiles
        final mergedValue = currentTile.value * 2;
        newRow[writeIndex] = currentTile.copyWith(
          value: mergedValue,
          isMerged: true,
        );
        scoreGained += mergedValue;
        i++; // Skip the next tile as it's been merged
      } else {
        // Just move the tile
        newRow[writeIndex] = currentTile;
      }
      writeIndex++;
    }

    // Check if the row has changed
    if (nonNullTiles.isNotEmpty) {
      // If we have tiles and they moved to different positions, mark as moved
      for (int i = 0; i < gridSize; i++) {
        if ((row[i] == null && newRow[i] != null) ||
            (row[i] != null && newRow[i] == null)) {
          moved = true;
          break;
        }
        if (row[i] != null && newRow[i] != null && row[i]!.value != newRow[i]!.value) {
          moved = true;
          break;
        }
      }
    }

    return _SlideResult(
      tiles: newRow,
      scoreGained: scoreGained,
      moved: moved,
    );
  }

  static GameStatus _checkGameStatus(GameState state) {
    // Check if player has won (reached 2048)
    for (final tile in state.allTiles) {
      if (tile.value >= 2048) {
        return GameStatus.won;
      }
    }

    // Check if board is full
    if (!state.isFull) {
      return GameStatus.playing;
    }

    // Check if any moves are possible
    for (int i = 0; i < gridSize; i++) {
      for (int j = 0; j < gridSize; j++) {
        final currentTile = state.board[i][j];
        if (currentTile == null) continue;

        // Check adjacent cells for possible merges
        final directions = [
          [-1, 0], [1, 0], [0, -1], [0, 1]
        ];
        
        for (final dir in directions) {
          final newI = i + dir[0];
          final newJ = j + dir[1];
          
          if (newI >= 0 && newI < gridSize && newJ >= 0 && newJ < gridSize) {
            final adjacentTile = state.board[newI][newJ];
            if (adjacentTile != null && adjacentTile.value == currentTile.value) {
              return GameStatus.playing;
            }
          }
        }
      }
    }

    return GameStatus.gameOver;
  }
}

class _SlideResult {
  final List<Tile?> tiles;
  final int scoreGained;
  final bool moved;

  _SlideResult({
    required this.tiles,
    required this.scoreGained,
    required this.moved,
  });
}