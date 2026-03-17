import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../game/models/game_state.dart';
import '../game/providers/game_provider.dart';
import '../widgets/game_board.dart';

class GameScreen extends ConsumerWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameNotifierProvider);
    final gameNotifier = ref.watch(gameNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8EF),
      body: SafeArea(
        child: Focus(
          autofocus: true,
          onKeyEvent: (node, event) {
            if (event is KeyDownEvent) {
              switch (event.logicalKey.keyLabel) {
                case 'Arrow Up':
                  gameNotifier.move(Direction.up);
                  return KeyEventResult.handled;
                case 'Arrow Down':
                  gameNotifier.move(Direction.down);
                  return KeyEventResult.handled;
                case 'Arrow Left':
                  gameNotifier.move(Direction.left);
                  return KeyEventResult.handled;
                case 'Arrow Right':
                  gameNotifier.move(Direction.right);
                  return KeyEventResult.handled;
              }
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onPanEnd: (details) {
              final velocity = details.velocity.pixelsPerSecond;
              final threshold = 200.0;
              
              if (velocity.dx.abs() > velocity.dy.abs()) {
                // Horizontal swipe
                if (velocity.dx > threshold) {
                  // Swipe right
                  HapticFeedback.lightImpact();
                  gameNotifier.move(Direction.right);
                } else if (velocity.dx < -threshold) {
                  // Swipe left
                  HapticFeedback.lightImpact();
                  gameNotifier.move(Direction.left);
                }
              } else {
                // Vertical swipe
                if (velocity.dy > threshold) {
                  // Swipe down
                  HapticFeedback.lightImpact();
                  gameNotifier.move(Direction.down);
                } else if (velocity.dy < -threshold) {
                  // Swipe up
                  HapticFeedback.lightImpact();
                  gameNotifier.move(Direction.up);
                }
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '2048',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF776E65),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _ScoreBox(
                          title: 'SCORE',
                          value: gameState.score,
                        ),
                        const SizedBox(height: 8),
                        _ScoreBox(
                          title: 'BEST',
                          value: gameState.bestScore,
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Subtitle
                const Text(
                  'Join the tiles, get to 2048!',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF776E65),
                  ),
                ),
                const SizedBox(height: 20),
                
                // New Game Button
                ElevatedButton(
                  onPressed: gameNotifier.newGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8F7A66),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'New Game',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                
                // Game Board
                const Expanded(
                  child: Center(
                    child: GameBoard(),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Instructions
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEE4DA),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFBBADA0), width: 2),
                  ),
                  child: const Column(
                    children: [
                      Text(
                        '🎮 HOW TO PLAY 2048',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF776E65),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '• Use ARROW KEYS or SWIPE to move tiles\n• When two tiles with the same number touch, they MERGE\n• Try to create the 2048 tile!\n• All tiles slide to the edge when you move',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF776E65),
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                
                // Controls hint
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _DirectionIndicator(
                      icon: Icons.keyboard_arrow_up,
                      label: 'UP',
                    ),
                    const SizedBox(width: 20),
                    _DirectionIndicator(
                      icon: Icons.keyboard_arrow_down,
                      label: 'DOWN',
                    ),
                    const SizedBox(width: 20),
                    _DirectionIndicator(
                      icon: Icons.keyboard_arrow_left,
                      label: 'LEFT',
                    ),
                    const SizedBox(width: 20),
                    _DirectionIndicator(
                      icon: Icons.keyboard_arrow_right,
                      label: 'RIGHT',
                    ),
                  ],
                ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScoreBox extends StatelessWidget {
  final String title;
  final int value;

  const _ScoreBox({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFBBADA0),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFFEEE4DA),
            ),
          ),
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _DirectionIndicator extends StatelessWidget {
  final IconData icon;
  final String label;

  const _DirectionIndicator({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFBBADA0),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(
            icon,
            size: 16,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF776E65),
          ),
        ),
      ],
    );
  }
}