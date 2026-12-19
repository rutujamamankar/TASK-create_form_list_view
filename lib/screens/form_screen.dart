import 'package:flutter/material.dart';

import '../models/bank_entry.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_text_field.dart';
import 'list_screen.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _accountController = TextEditingController();
  final TextEditingController _ifscController = TextEditingController();
  final TextEditingController _bankController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _hideAccountNumber = true;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _addressController.dispose();
    _accountController.dispose();
    _ifscController.dispose();
    _bankController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------
  // VALIDATORS
  // -----------------
  String? _validateName(String? value) {
    final String name = value?.trim() ?? '';

    if (name.isEmpty) {
      return 'Please enter your full name';
    }

    if (name.length < 3) {
      return 'Name must contain at least 3 characters';
    }

    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(name)) {
      return 'Name can contain only letters and spaces';
    }

    return null;
  }

  String? _validateAddress(String? value) {
    final String address = value?.trim() ?? '';

    if (address.isEmpty) {
      return 'Please enter your address';
    }

    if (address.length < 5) {
      return 'Please enter a valid address';
    }

    return null;
  }

  String? _validateAccountNumber(String? value) {
    final String account = value?.trim() ?? '';

    if (account.isEmpty) {
      return 'Please enter account number';
    }

    if (!RegExp(r'^\d+$').hasMatch(account)) {
      return 'Account number must contain digits only';
    }

    if (account.length < 9 || account.length > 18) {
      return 'Account number must be 9–18 digits';
    }

    return null;
  }

  String? _validateIfsc(String? value) {
    final String ifsc = value?.trim().toUpperCase() ?? '';

    if (ifsc.isEmpty) {
      return 'Please enter IFSC code';
    }

    if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(ifsc)) {
      return 'Enter a valid IFSC code';
    }

    return null;
  }

  String? _validateBank(String? value) {
    final String bank = value?.trim() ?? '';

    if (bank.isEmpty) {
      return 'Please enter bank name';
    }

    if (bank.length < 2) {
      return 'Please enter a valid bank name';
    }

    return null;
  }

  String? _validatePhone(String? value) {
    final String phone = value?.trim() ?? '';
    if (phone.isEmpty) {
      return null;
    }
    if (!RegExp(r'^\d{10}$').hasMatch(phone)) {
      return 'Phone number must contain exactly 10 digits';
    }

    return null;
  }

  String? _validateEmail(String? value) {
    final String email = value?.trim() ?? '';

    if (email.isEmpty) {
      return null;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  void _submitForm() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final BankEntry entry = BankEntry(
      name: _nameController.text.trim(),
      address: _addressController.text.trim(),
      accountNumber: _accountController.text.trim(),
      ifscCode: _ifscController.text.trim().toUpperCase(),
      bankName: _bankController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ListScreen(newEntry: entry, showSubmittedMessage: true),
      ),
    );
  }

  void _clearForm() {
    _nameController.clear();
    _addressController.clear();
    _accountController.clear();
    _ifscController.clear();
    _bankController.clear();
    _phoneController.clear();
    _emailController.clear();
    setState(() {
      _hideAccountNumber = true;
    });
    _formKey.currentState?.reset();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Form cleared'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final bool isDesktop = screenSize.width >= 900;
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: isDesktop ? 32 : 18,
        title: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primary, AppTheme.secondary],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.account_balance_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BankVault',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textDark,
                  ),
                ),
                Text(
                  'Secure Account Management',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              tooltip: 'View submitted accounts',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ListScreen()),
                );
              },
              icon: const Icon(Icons.list_alt_rounded, color: AppTheme.primary),
            ),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 32 : 18,
              vertical: 24,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1050),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Add Bank Account',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Enter the account information below to securely add a new record.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(isDesktop ? 30 : 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: const Color(0xFFE5ECF4)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 24,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _sectionHeader(
                              icon: Icons.person_outline_rounded,
                              title: 'Personal Information',
                              subtitle: 'Basic details of the account holder',
                            ),
                            const SizedBox(height: 22),
                            if (isDesktop)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: CustomTextField(
                                      label: 'Full Name *',
                                      hint: 'Enter full name',
                                      icon: Icons.person_outline_rounded,
                                      controller: _nameController,
                                      validator: _validateName,
                                    ),
                                  ),
                                  const SizedBox(width: 18),
                                  Expanded(
                                    child: CustomTextField(
                                      label: 'Phone',
                                      hint: 'Enter 10-digit phone number',
                                      icon: Icons.phone_outlined,
                                      controller: _phoneController,
                                      keyboardType: TextInputType.phone,
                                      validator: _validatePhone,
                                    ),
                                  ),
                                ],
                              )
                            else ...[
                              CustomTextField(
                                label: 'Full Name *',
                                hint: 'Enter full name',
                                icon: Icons.person_outline_rounded,
                                controller: _nameController,
                                validator: _validateName,
                              ),
                              const SizedBox(height: 16),
                              CustomTextField(
                                label: 'Phone',
                                hint: 'Enter 10-digit phone number',
                                icon: Icons.phone_outlined,
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                validator: _validatePhone,
                              ),
                            ],
                            const SizedBox(height: 16),
                            CustomTextField(
                              label: 'Address *',
                              hint: 'Enter complete address',
                              icon: Icons.location_on_outlined,
                              controller: _addressController,
                              validator: _validateAddress,
                              maxLines: 3,
                            ),
                            const SizedBox(height: 16),
                            CustomTextField(
                              label: 'Email',
                              hint: 'Enter email address',
                              icon: Icons.email_outlined,
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              validator: _validateEmail,
                            ),
                            const SizedBox(height: 34),
                            _sectionHeader(
                              icon: Icons.account_balance_outlined,
                              title: 'Bank Information',
                              subtitle:
                                  'Account and bank identification details',
                            ),
                            const SizedBox(height: 22),
                            if (isDesktop)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: CustomTextField(
                                      label: 'Bank Name *',
                                      hint: 'e.g. State Bank of India',
                                      icon: Icons.account_balance_rounded,
                                      controller: _bankController,
                                      validator: _validateBank,
                                    ),
                                  ),
                                  const SizedBox(width: 18),
                                  Expanded(
                                    child: CustomTextField(
                                      label: 'IFSC Code *',
                                      hint: 'e.g. SBIN0001234',
                                      icon: Icons.verified_outlined,
                                      controller: _ifscController,
                                      keyboardType: TextInputType.text,
                                      validator: _validateIfsc,
                                    ),
                                  ),
                                ],
                              )
                            else ...[
                              CustomTextField(
                                label: 'Bank Name *',
                                hint: 'e.g. State Bank of India',
                                icon: Icons.account_balance_rounded,
                                controller: _bankController,
                                validator: _validateBank,
                              ),
                              const SizedBox(height: 16),
                              CustomTextField(
                                label: 'IFSC Code *',
                                hint: 'e.g. SBIN0001234',
                                icon: Icons.verified_outlined,
                                controller: _ifscController,
                                keyboardType: TextInputType.text,
                                validator: _validateIfsc,
                              ),
                            ],
                            const SizedBox(height: 16),
                            CustomTextField(
                              label: 'Account Number *',
                              hint: 'Enter account number',
                              icon: Icons.credit_card_outlined,
                              controller: _accountController,
                              keyboardType: TextInputType.number,
                              obscureText: _hideAccountNumber,
                              validator: _validateAccountNumber,
                              suffixIcon: IconButton(
                                tooltip: _hideAccountNumber
                                    ? 'Show Account Number'
                                    : 'Hide Account Number',
                                onPressed: () {
                                  setState(() {
                                    _hideAccountNumber = !_hideAccountNumber;
                                  });
                                },
                                icon: Icon(
                                  _hideAccountNumber
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppTheme.secondary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0F7FF),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: const Color(0xFFD9E9FA),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 34,
                                    width: 34,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                      Icons.security_rounded,
                                      size: 18,
                                      color: AppTheme.secondary,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Secure Information',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w800,
                                            color: AppTheme.textDark,
                                          ),
                                        ),
                                        SizedBox(height: 3),
                                        Text(
                                          'Your account number is protected and masked when displayed in the account list.',
                                          style: TextStyle(
                                            fontSize: 11,
                                            height: 1.4,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 28),
                            if (isDesktop)
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _clearForm,
                                      icon: const Icon(
                                        Icons.restart_alt_rounded,
                                      ),
                                      label: const Text('Clear'),
                                      style: OutlinedButton.styleFrom(
                                        minimumSize: const Size(
                                          double.infinity,
                                          54,
                                        ),
                                        foregroundColor: AppTheme.primary,
                                        side: const BorderSide(
                                          color: Color(0xFFD5DFEA),
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    flex: 2,
                                    child: ElevatedButton.icon(
                                      onPressed: _submitForm,
                                      icon: const Icon(
                                        Icons.check_circle_outline_rounded,
                                      ),
                                      label: const Text(
                                        'Submit',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            else
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: _clearForm,
                                      icon: const Icon(
                                        Icons.restart_alt_rounded,
                                      ),
                                      label: const Text('Clear'),
                                      style: OutlinedButton.styleFrom(
                                        minimumSize: const Size(
                                          double.infinity,
                                          54,
                                        ),
                                        foregroundColor: AppTheme.primary,
                                        side: const BorderSide(
                                          color: Color(0xFFD5DFEA),
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    flex: 2,
                                    child: ElevatedButton.icon(
                                      onPressed: _submitForm,
                                      icon: const Icon(
                                        Icons.check_circle_outline_rounded,
                                      ),
                                      label: const Text(
                                        'Submit',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: Text(
                          'Fields marked with * are required',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blueGrey.shade400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF3FF),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: AppTheme.secondary, size: 22),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
