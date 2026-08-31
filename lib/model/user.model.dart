import 'account.model.dart';
import 'bank.model.dart';
import 'customer.model.dart';
import 'feature.model.dart';

class User {
  final AccountModel account;
  final BankModel bank;
  final CustomerModel customer;
  final FeatureModel features;

  User({
    required this.account,
    required this.bank,
    required this.customer,
    required this.features,
  });

  User copyWith({
    AccountModel? account,
    BankModel? bank,
    CustomerModel? customer,
    FeatureModel? features,
  }) {
    return User(
      account: account ?? this.account,
      bank: bank ?? this.bank,
      customer: customer ?? this.customer,
      features: features ?? this.features,
    );
  }

  factory User.fromJson(Map<String, dynamic> json) {
    final accountJson = json['account'] as Map<String, dynamic>;
    final bankJson = json['bank'] as Map<String, dynamic>;
    final customerJson = json['customer'] as Map<String, dynamic>;
    final featuresJson = json['features'] as Map<String, dynamic>;

    return User(
      account: AccountModel(
        accountNumber: accountJson['accountNumber'] as String,
        accountName: accountJson['accountName'] as String,
        accountType: accountJson['accountType'] as String,
        currency: accountJson['currency'] as String,
        balance: (accountJson['balance'] as num).toDouble(),
        availableBalance: (accountJson['availableBalance'] as num).toDouble(),
        status: accountJson['status'] as String,
        openedDate: DateTime.parse(accountJson['openedDate'] as String),
      ),
      bank: BankModel(
        bankName: bankJson['bankName'] as String,
        branch: bankJson['branch'] as String,
        branchCode: bankJson['branchCode'] as String,
      ),
      customer: CustomerModel(
        customerId: customerJson['customerId'] as String,
        firstName: customerJson['firstName'] as String,
        middleName: customerJson['middleName'] as String,
        lastName: customerJson['lastName'] as String,
      ),
      features: FeatureModel(
        onlineBanking: featuresJson['onlineBanking'] as bool,
        mobileBanking: featuresJson['mobileBanking'] as bool,
        cashIn: featuresJson['cashIn'] as bool,
        cashOut: featuresJson['cashOut'] as bool,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'account': {
        'accountNumber': account.accountNumber,
        'accountName': account.accountName,
        'accountType': account.accountType,
        'currency': account.currency,
        'balance': account.balance,
        'availableBalance': account.availableBalance,
        'status': account.status,
        'openedDate': account.openedDate.toIso8601String().split('T').first,
      },
      'bank': {
        'bankName': bank.bankName,
        'branch': bank.branch,
        'branchCode': bank.branchCode,
      },
      'customer': {
        'customerId': customer.customerId,
        'firstName': customer.firstName,
        'middleName': customer.middleName,
        'lastName': customer.lastName,
      },
      'features': {
        'onlineBanking': features.onlineBanking,
        'mobileBanking': features.mobileBanking,
        'cashIn': features.cashIn,
        'cashOut': features.cashOut,
      },
    };
  }

  @override
  String toString() {
    return 'User(account: $account, bank: $bank, customer: $customer, features: $features)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is User &&
            other.account == account &&
            other.bank == bank &&
            other.customer == customer &&
            other.features == features;
  }

  @override
  int get hashCode {
    return Object.hash(account, bank, customer, features);
  }
}
