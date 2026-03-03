import 'dart:io';

void main() {
  Game game = Game();
  game.start();
}

class Player {
  String symbol;

  Player(this.symbol);
}

class Board {
  List<String> _cells = List.filled(9, ' ');

  void display() {
    print("""
 ${_cells[0]} | ${_cells[1]} | ${_cells[2]}
-----------
 ${_cells[3]} | ${_cells[4]} | ${_cells[5]}
-----------
 ${_cells[6]} | ${_cells[7]} | ${_cells[8]}
""");
  }

  bool isValidMove(int position) {
    return position >= 1 &&
        position <= 9 &&
        _cells[position - 1] == ' ';
  }

  void makeMove(int position, String symbol) {
    _cells[position - 1] = symbol;
  }

  bool checkWinner(String symbol) {
    List<List<int>> winningPositions = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var combo in winningPositions) {
      if (_cells[combo[0]] == symbol &&
          _cells[combo[1]] == symbol &&
          _cells[combo[2]] == symbol) {
        return true;
      }
    }
    return false;
  }

  bool isDraw() {
    return !_cells.contains(' ');
  }
}

class Game {
  late Board board;
  late Player playerX;
  late Player playerO;
  late Player currentPlayer;

  Game() {
    board = Board();
    playerX = Player('X');
    playerO = Player('O');
    currentPlayer = playerX;
  }

  void start() {
    bool gameOver = false;

    while (!gameOver) {
      board.display();
      print("Player ${currentPlayer.symbol}, choose position (1-9): ");

      int? position = int.tryParse(stdin.readLineSync()!);

      if (position == null || !board.isValidMove(position)) {
        print("Invalid move..Try again.\n");
        continue;
      }

      board.makeMove(position, currentPlayer.symbol);

      if (board.checkWinner(currentPlayer.symbol)) {
        board.display();
        print("Player ${currentPlayer.symbol} Wins.");
        gameOver = true;
      } else if (board.isDraw()) {
        board.display();
        print("It's a Draw.");
        gameOver = true;
      } else {
        switchPlayer();
      }
    }
  }
  void switchPlayer() {
    currentPlayer =
        currentPlayer == playerX ? playerO : playerX;
  }
}