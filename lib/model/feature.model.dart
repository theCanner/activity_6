class FeatureModel {
  final bool onlineBanking;
  final bool mobileBanking;
  final bool cashIn;
  final bool cashOut;

  FeatureModel({
    required this.onlineBanking,
    required this.mobileBanking,
    required this.cashIn,
    required this.cashOut,
  });

  FeatureModel copyWith({
    bool? onlineBanking,
    bool? mobileBanking,
    bool? cashIn,
    bool? cashOut,
  }) {
    return FeatureModel(
      onlineBanking: onlineBanking ?? this.onlineBanking,
      mobileBanking: mobileBanking ?? this.mobileBanking,
      cashIn: cashIn ?? this.cashIn,
      cashOut: cashOut ?? this.cashOut,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is FeatureModel &&
            other.onlineBanking == onlineBanking &&
            other.mobileBanking == mobileBanking &&
            other.cashIn == cashIn &&
            other.cashOut == cashOut;
  }

  @override
  int get hashCode {
    return Object.hash(onlineBanking, mobileBanking, cashIn, cashOut);
  }
}
