class AccountModel {
  final String accountNumber;
  final String accountName;
  final String accountType;
  final String currency;
  final double balance;
  final double availableBalance;
  final String status;
  final DateTime openedDate;

  AccountModel({
    required this.accountNumber,
    required this.accountName,
    required this.accountType,
    required this.currency,
    required this.balance,
    required this.availableBalance,
    required this.status,
    required this.openedDate,
  });

  AccountModel copyWith({
    String? accountNumber,
    String? accountName,
    String? accountType,
    String? currency,
    double? balance,
    double? availableBalance,
    String? status,
    DateTime? openedDate,
  }) {
    return AccountModel(
      accountNumber: accountNumber ?? this.accountNumber,
      accountName: accountName ?? this.accountName,
      accountType: accountType ?? this.accountType,
      currency: currency ?? this.currency,
      balance: balance ?? this.balance,
      availableBalance: availableBalance ?? this.availableBalance,
      status: status ?? this.status,
      openedDate: openedDate ?? this.openedDate,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AccountModel &&
            other.accountNumber == accountNumber &&
            other.accountName == accountName &&
            other.accountType == accountType &&
            other.currency == currency &&
            other.balance == balance &&
            other.availableBalance == availableBalance &&
            other.status == status &&
            other.openedDate == openedDate;
  }

  @override
  int get hashCode {
    return Object.hash(
      accountNumber,
      accountName,
      accountType,
      currency,
      balance,
      availableBalance,
      status,
      openedDate,
    );
  }
}
