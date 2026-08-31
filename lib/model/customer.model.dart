class CustomerModel {
  final String customerId;
  final String firstName;
  final String middleName;
  final String lastName;

  CustomerModel({
    required this.customerId,
    required this.firstName,
    required this.middleName,
    required this.lastName,
  });

  CustomerModel copyWith({
    String? customerId,
    String? firstName,
    String? middleName,
    String? lastName,
  }) {
    return CustomerModel(
      customerId: customerId ?? this.customerId,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CustomerModel &&
            other.customerId == customerId &&
            other.firstName == firstName &&
            other.middleName == middleName &&
            other.lastName == lastName;
  }

  @override
  int get hashCode {
    return Object.hash(customerId, firstName, middleName, lastName);
  }
}
