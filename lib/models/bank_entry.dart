class BankEntry {
  final String name;
  final String address;
  final String accountNumber;
  final String ifscCode;
  final String bankName;
  final String phone;
  final String email;

  BankEntry({
    required this.name,
    required this.address,
    required this.accountNumber,
    required this.ifscCode,
    required this.bankName,
    this.phone = '',
    this.email = '',
  });
}