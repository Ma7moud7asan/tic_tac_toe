import 'dart:io';

List board = [1, 2, 3, 4, 5, 6, 7, 8, 9];

void displayBoard(){
  print("| ${board[0]} | ${board[1]} | ${board[2]} |");
  print("-------------");
  print("| ${board[3]} | ${board[4]} | ${board[5]} |");
  print("-------------");
  print("| ${board[6]} | ${board[7]} | ${board[8]} |");
}
List<dynamic> getInput(int num, String xo){
  if(board[num-1] == num && xo == "X"){
      board[num-1] = "X";

  }
  else if(board[num-1] == num && xo == "O"){
      board[num-1] = "O";
  }
  else{
      print("Number is used!!");
      print("Choose another number: ");
      num = int.parse(stdin.readLineSync()!);
      getInput(num, xo);
  }
  return board;
}

bool checkWinner(String player){
  var winPatterns=[
    [0, 1, 2], [3, 4, 5], [6, 7, 8],
    [0, 3, 6], [1, 4, 7], [2, 5, 8],
    [0, 4, 8], [2, 4, 6]
  ];
  for (var p in winPatterns){
    if (board[p[0]] == player && board[p[1]] == player && board[p[2]] == player) return true;
  }
  return false;
}
bool isDraw(){
  for (var item in board){
    if (item != "X" && item != "O"){
      return false;
    }
  }
  return true;
}

void main(){
  while (true){
    displayBoard();
    print("--------------------------------");
    stdout.write("Player X: Choose a number (1-9): ");
    int X = int.parse(stdin.readLineSync() ?? "");
    board = getInput(X, "X");
    displayBoard();
    if (checkWinner("X") == true) {
      print("-------Player X won!!!--------");
      break;
    }
    if (isDraw()) {
      displayBoard();
      print("--------Draw-------");
      break;
    }

    stdout.write("Player O: Choose a number (1-9): ");
    int O = int.parse(stdin.readLineSync()!);
    board = getInput(O, "O");
    if (checkWinner("O") == true) {
      print("-------Player O won!!!--------");
      break;
    }
    if (isDraw()) {
      displayBoard();
      print("--------Draw-------");
      break;
    }
  }
}