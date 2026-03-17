// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GameState _$GameStateFromJson(Map<String, dynamic> json) {
  return _GameState.fromJson(json);
}

/// @nodoc
mixin _$GameState {
  List<List<Tile?>> get board => throw _privateConstructorUsedError;
  int get score => throw _privateConstructorUsedError;
  int get bestScore => throw _privateConstructorUsedError;
  GameStatus get status => throw _privateConstructorUsedError;
  bool get canUndo => throw _privateConstructorUsedError;
  List<Tile> get previousBoard => throw _privateConstructorUsedError;

  /// Serializes this GameState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameStateCopyWith<GameState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStateCopyWith<$Res> {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) then) =
      _$GameStateCopyWithImpl<$Res, GameState>;
  @useResult
  $Res call({
    List<List<Tile?>> board,
    int score,
    int bestScore,
    GameStatus status,
    bool canUndo,
    List<Tile> previousBoard,
  });
}

/// @nodoc
class _$GameStateCopyWithImpl<$Res, $Val extends GameState>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? board = null,
    Object? score = null,
    Object? bestScore = null,
    Object? status = null,
    Object? canUndo = null,
    Object? previousBoard = null,
  }) {
    return _then(
      _value.copyWith(
            board: null == board
                ? _value.board
                : board // ignore: cast_nullable_to_non_nullable
                      as List<List<Tile?>>,
            score: null == score
                ? _value.score
                : score // ignore: cast_nullable_to_non_nullable
                      as int,
            bestScore: null == bestScore
                ? _value.bestScore
                : bestScore // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as GameStatus,
            canUndo: null == canUndo
                ? _value.canUndo
                : canUndo // ignore: cast_nullable_to_non_nullable
                      as bool,
            previousBoard: null == previousBoard
                ? _value.previousBoard
                : previousBoard // ignore: cast_nullable_to_non_nullable
                      as List<Tile>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GameStateImplCopyWith<$Res>
    implements $GameStateCopyWith<$Res> {
  factory _$$GameStateImplCopyWith(
    _$GameStateImpl value,
    $Res Function(_$GameStateImpl) then,
  ) = __$$GameStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<List<Tile?>> board,
    int score,
    int bestScore,
    GameStatus status,
    bool canUndo,
    List<Tile> previousBoard,
  });
}

/// @nodoc
class __$$GameStateImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameStateImpl>
    implements _$$GameStateImplCopyWith<$Res> {
  __$$GameStateImplCopyWithImpl(
    _$GameStateImpl _value,
    $Res Function(_$GameStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? board = null,
    Object? score = null,
    Object? bestScore = null,
    Object? status = null,
    Object? canUndo = null,
    Object? previousBoard = null,
  }) {
    return _then(
      _$GameStateImpl(
        board: null == board
            ? _value._board
            : board // ignore: cast_nullable_to_non_nullable
                  as List<List<Tile?>>,
        score: null == score
            ? _value.score
            : score // ignore: cast_nullable_to_non_nullable
                  as int,
        bestScore: null == bestScore
            ? _value.bestScore
            : bestScore // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as GameStatus,
        canUndo: null == canUndo
            ? _value.canUndo
            : canUndo // ignore: cast_nullable_to_non_nullable
                  as bool,
        previousBoard: null == previousBoard
            ? _value._previousBoard
            : previousBoard // ignore: cast_nullable_to_non_nullable
                  as List<Tile>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GameStateImpl implements _GameState {
  const _$GameStateImpl({
    final List<List<Tile?>> board = const [],
    this.score = 0,
    this.bestScore = 0,
    this.status = GameStatus.playing,
    this.canUndo = false,
    final List<Tile> previousBoard = const [],
  }) : _board = board,
       _previousBoard = previousBoard;

  factory _$GameStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$GameStateImplFromJson(json);

  final List<List<Tile?>> _board;
  @override
  @JsonKey()
  List<List<Tile?>> get board {
    if (_board is EqualUnmodifiableListView) return _board;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_board);
  }

  @override
  @JsonKey()
  final int score;
  @override
  @JsonKey()
  final int bestScore;
  @override
  @JsonKey()
  final GameStatus status;
  @override
  @JsonKey()
  final bool canUndo;
  final List<Tile> _previousBoard;
  @override
  @JsonKey()
  List<Tile> get previousBoard {
    if (_previousBoard is EqualUnmodifiableListView) return _previousBoard;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_previousBoard);
  }

  @override
  String toString() {
    return 'GameState(board: $board, score: $score, bestScore: $bestScore, status: $status, canUndo: $canUndo, previousBoard: $previousBoard)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameStateImpl &&
            const DeepCollectionEquality().equals(other._board, _board) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.bestScore, bestScore) ||
                other.bestScore == bestScore) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.canUndo, canUndo) || other.canUndo == canUndo) &&
            const DeepCollectionEquality().equals(
              other._previousBoard,
              _previousBoard,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_board),
    score,
    bestScore,
    status,
    canUndo,
    const DeepCollectionEquality().hash(_previousBoard),
  );

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      __$$GameStateImplCopyWithImpl<_$GameStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GameStateImplToJson(this);
  }
}

abstract class _GameState implements GameState {
  const factory _GameState({
    final List<List<Tile?>> board,
    final int score,
    final int bestScore,
    final GameStatus status,
    final bool canUndo,
    final List<Tile> previousBoard,
  }) = _$GameStateImpl;

  factory _GameState.fromJson(Map<String, dynamic> json) =
      _$GameStateImpl.fromJson;

  @override
  List<List<Tile?>> get board;
  @override
  int get score;
  @override
  int get bestScore;
  @override
  GameStatus get status;
  @override
  bool get canUndo;
  @override
  List<Tile> get previousBoard;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
