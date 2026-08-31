import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:activity_1/model/user.model.dart';

void main() {
  test('converts banking json to user model and back', () {
    final json = {
      'account': {
        'accountNumber': '000123456789',
        'accountName': 'Juan Dela Cruz',
        'accountType': 'Savings',
        'currency': 'PHP',
        'balance': 10000.0,
        'availableBalance': 9500.0,
        'status': 'Active',
        'openedDate': '2025-01-15',
      },
      'bank': {
        'bankName': 'Sample Bank',
        'branch': 'Main Branch',
        'branchCode': '0001',
      },
      'customer': {
        'customerId': 'CUST-00123',
        'firstName': 'Juan',
        'middleName': 'Santos',
        'lastName': 'Dela Cruz',
      },
      'features': {
        'onlineBanking': true,
        'mobileBanking': true,
        'cashIn': true,
        'cashOut': true,
      },
    };

    final user = User.fromJson(json);
    final encoded = jsonEncode(user.toJson());
    final decoded = jsonDecode(encoded) as Map<String, dynamic>;

    expect(user.account.accountNumber, '000123456789');
    expect(user.customer.firstName, 'Juan');
    expect(decoded, json);
  });

  test('copies nested account values', () {
    final user = User.fromJson({
      'account': {
        'accountNumber': '000123456789',
        'accountName': 'Juan Dela Cruz',
        'accountType': 'Savings',
        'currency': 'PHP',
        'balance': 10000.0,
        'availableBalance': 9500.0,
        'status': 'Active',
        'openedDate': '2025-01-15',
      },
      'bank': {
        'bankName': 'Sample Bank',
        'branch': 'Main Branch',
        'branchCode': '0001',
      },
      'customer': {
        'customerId': 'CUST-00123',
        'firstName': 'Juan',
        'middleName': 'Santos',
        'lastName': 'Dela Cruz',
      },
      'features': {
        'onlineBanking': true,
        'mobileBanking': true,
        'cashIn': true,
        'cashOut': true,
      },
    });

    final updatedUser = user.copyWith(
      account: user.account.copyWith(accountNumber: '123'),
    );

    expect(updatedUser.account.accountNumber, '123');
    expect(updatedUser.account.accountName, 'Juan Dela Cruz');
  });
}
