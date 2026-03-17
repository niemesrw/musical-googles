import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/game_state.dart';
import '../logic/game_logic.dart';

part 'game_provider.g.dart';

@riverpod
class GameNotifier extends _$GameNotifier {
  static const String _bestScoreKey = 'best_score';

  @override
  GameState build() {
    _loadBestScore();
    return GameLogic.initializeGame();
  }

  void move(Direction direction) {
    print('Moving $direction');
    final oldState = state;
    state = GameLogic.move(state, direction);
    print('State changed: ${oldState != state}');
    _saveBestScore();
  }

  void newGame() {
    state = GameLogic.resetGame(state);
    _saveBestScore();
  }

  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    final bestScore = prefs.getInt(_bestScoreKey) ?? 0;
    state = state.copyWith(bestScore: bestScore);
  }

  Future<void> _saveBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, state.bestScore);
  }
}