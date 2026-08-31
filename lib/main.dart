import 'package:activity_1/data/user.data.dart';
import 'package:activity_1/model/user.model.dart';

void printUser(User user) {
  print(user.toJson().toString());
}

void main() {
  final newUsers = users;
  for (var newUser in newUsers) {
    printUser(newUser);
  }

  print('Index 1 == Index 2: ${users[1] == users[2]}');
  print('Index 3 == Index 5: ${users[3] == users[5]}');
  print('Index 4 == Index 4: ${users[4] == users[4]}');

  final updatedUser = users[0].copyWith(
    account: users[0].account.copyWith(accountNumber: '999999999'),
  );
  print('Original : ${users[0].toJson()} vs Updated : ${updatedUser.toJson()}');
}
