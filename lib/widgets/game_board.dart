import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game/models/game_state.dart';
import '../game/providers/game_provider.dart';
import 'tile_widget.dart';

class GameBoard extends ConsumerWidget {
  const GameBoard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameNotifierProvider);
    final gameNotifier = ref.watch(gameNotifierProvider.notifier);
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final boardSize = constraints.maxWidth.clamp(280.0, 400.0);
        final tileSize = (boardSize - 60) / 4; // 60 for gaps (15 * 4)
        
        return Container(
          width: boardSize,
          height: boardSize,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFFBBADA0),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              // Background grid
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemCount: 16,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFCDC1B4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  );
                },
              ),
              // Actual tiles
              ...gameState.allTiles.map((tile) {
                final left = 15.0 + (tile.col * (tileSize + 15));
                final top = 15.0 + (tile.row * (tileSize + 15));
                
                return AnimatedPositioned(
                  key: ValueKey(tile.id ?? '${tile.row}_${tile.col}_${tile.value}'),
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeInOut,
                  left: left,
                  top: top,
                  child: TileWidget(
                    tile: tile,
                    size: tileSize,
                  ),
                );
              }).toList(),
              // Game over overlay
              if (gameState.status == GameStatus.gameOver)
                _GameOverOverlay(
                  boardSize: boardSize,
                  onRestart: gameNotifier.newGame,
                ),
              // Win overlay
              if (gameState.status == GameStatus.won)
                _WinOverlay(
                  boardSize: boardSize,
                  onRestart: gameNotifier.newGame,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _GameOverOverlay extends StatelessWidget {
  final double boardSize;
  final VoidCallback onRestart;

  const _GameOverOverlay({
    required this.boardSize,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: boardSize,
      height: boardSize,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Game Over!',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF776E65),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onRestart,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8F7A66),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 15,
              ),
            ),
            child: const Text(
              'Try Again',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class _WinOverlay extends StatelessWidget {
  final double boardSize;
  final VoidCallback onRestart;

  const _WinOverlay({
    required this.boardSize,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: boardSize,
      height: boardSize,
      decoration: BoxDecoration(
        color: Colors.yellow.withOpacity(0.8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'You Won!',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF776E65),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            '🎉 2048! 🎉',
            style: TextStyle(
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onRestart,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF8F7A66),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 15,
              ),
            ),
            child: const Text(
              'Play Again',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}