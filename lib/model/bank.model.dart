class BankModel {
  final String bankName;
  final String branch;
  final String branchCode;

  BankModel({
    required this.bankName,
    required this.branch,
    required this.branchCode,
  });

  BankModel copyWith({String? bankName, String? branch, String? branchCode}) {
    return BankModel(
      bankName: bankName ?? this.bankName,
      branch: branch ?? this.branch,
      branchCode: branchCode ?? this.branchCode,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BankModel &&
            other.bankName == bankName &&
            other.branch == branch &&
            other.branchCode == branchCode;
  }

  @override
  int get hashCode {
    return Object.hash(bankName, branch, branchCode);
  }
}
