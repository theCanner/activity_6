import 'package:activity_1/model/account.model.dart';
import 'package:activity_1/model/bank.model.dart';
import 'package:activity_1/model/customer.model.dart';
import 'package:activity_1/model/feature.model.dart';
import 'package:activity_1/model/user.model.dart';

final List<User> users = [
  User(
    account: AccountModel(
      accountNumber: '000123456789',
      accountName: 'Juan Dela Cruz',
      accountType: 'Savings',
      currency: 'PHP',
      balance: 10000.0,
      availableBalance: 9500.0,
      status: 'Active',
      openedDate: DateTime(2025, 1, 15),
    ),
    bank: BankModel(
      bankName: 'Sample Bank',
      branch: 'Main Branch',
      branchCode: '0001',
    ),
    customer: CustomerModel(
      customerId: 'CUST-00123',
      firstName: 'Juan',
      middleName: 'Santos',
      lastName: 'Dela Cruz',
    ),
    features: FeatureModel(
      onlineBanking: true,
      mobileBanking: true,
      cashIn: true,
      cashOut: true,
    ),
  ),
  User(
    account: AccountModel(
      accountNumber: '000987654321',
      accountName: 'Ana Reyes',
      accountType: 'Savings',
      currency: 'PHP',
      balance: 8500.0,
      availableBalance: 8200.0,
      status: 'Active',
      openedDate: DateTime(2025, 2, 10),
    ),
    bank: BankModel(
      bankName: 'Sample Bank',
      branch: 'North Branch',
      branchCode: '0002',
    ),
    customer: CustomerModel(
      customerId: 'CUST-00124',
      firstName: 'Ana',
      middleName: 'Garcia',
      lastName: 'Reyes',
    ),
    features: FeatureModel(
      onlineBanking: true,
      mobileBanking: true,
      cashIn: true,
      cashOut: false,
    ),
  ),
  User(
    account: AccountModel(
      accountNumber: '000246813579',
      accountName: 'Ben Santos',
      accountType: 'Checking',
      currency: 'PHP',
      balance: 15000.0,
      availableBalance: 14500.0,
      status: 'Active',
      openedDate: DateTime(2025, 3, 5),
    ),
    bank: BankModel(
      bankName: 'Sample Bank',
      branch: 'South Branch',
      branchCode: '0003',
    ),
    customer: CustomerModel(
      customerId: 'CUST-00125',
      firstName: 'Ben',
      middleName: 'Lopez',
      lastName: 'Santos',
    ),
    features: FeatureModel(
      onlineBanking: true,
      mobileBanking: false,
      cashIn: true,
      cashOut: true,
    ),
  ),
  User(
    account: AccountModel(
      accountNumber: '000135792468',
      accountName: 'Cara Mendoza',
      accountType: 'Savings',
      currency: 'PHP',
      balance: 6200.0,
      availableBalance: 6000.0,
      status: 'Active',
      openedDate: DateTime(2025, 4, 20),
    ),
    bank: BankModel(
      bankName: 'Sample Bank',
      branch: 'East Branch',
      branchCode: '0004',
    ),
    customer: CustomerModel(
      customerId: 'CUST-00126',
      firstName: 'Cara',
      middleName: 'Flores',
      lastName: 'Mendoza',
    ),
    features: FeatureModel(
      onlineBanking: false,
      mobileBanking: true,
      cashIn: true,
      cashOut: true,
    ),
  ),
  User(
    account: AccountModel(
      accountNumber: '000112233445',
      accountName: 'Dan Ramos',
      accountType: 'Checking',
      currency: 'PHP',
      balance: 12000.0,
      availableBalance: 11800.0,
      status: 'Active',
      openedDate: DateTime(2025, 5, 12),
    ),
    bank: BankModel(
      bankName: 'Sample Bank',
      branch: 'West Branch',
      branchCode: '0005',
    ),
    customer: CustomerModel(
      customerId: 'CUST-00127',
      firstName: 'Dan',
      middleName: 'Cruz',
      lastName: 'Ramos',
    ),
    features: FeatureModel(
      onlineBanking: true,
      mobileBanking: true,
      cashIn: false,
      cashOut: true,
    ),
  ),
  User(
    account: AccountModel(
      accountNumber: '000556677889',
      accountName: 'Ella Navarro',
      accountType: 'Savings',
      currency: 'PHP',
      balance: 5000.0,
      availableBalance: 4800.0,
      status: 'Inactive',
      openedDate: DateTime(2025, 6, 18),
    ),
    bank: BankModel(
      bankName: 'Sample Bank',
      branch: 'Central Branch',
      branchCode: '0006',
    ),
    customer: CustomerModel(
      customerId: 'CUST-00128',
      firstName: 'Ella',
      middleName: 'Torres',
      lastName: 'Navarro',
    ),
    features: FeatureModel(
      onlineBanking: false,
      mobileBanking: false,
      cashIn: true,
      cashOut: false,
    ),
  ),
];
