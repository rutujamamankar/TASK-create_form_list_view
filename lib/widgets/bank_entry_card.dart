import 'package:flutter/material.dart';
import '../models/bank_entry.dart';
import '../theme/app_theme.dart';

class BankEntryCard extends StatefulWidget {
  final BankEntry entry;
  final VoidCallback onDelete;

  const BankEntryCard({
    super.key,
    required this.entry,
    required this.onDelete,
  });

  @override
  State<BankEntryCard> createState() =>
      _BankEntryCardState();
}

class _BankEntryCardState
    extends State<BankEntryCard> {
  bool hideAccountNumber = true;

  String get maskedAccountNumber {
    final String account =
        widget.entry.accountNumber;

    if (account.length <= 4) {
      return account;
    }

    final int hiddenLength =
        account.length - 4;

    return '•' * hiddenLength +
        account.substring(account.length - 4);
  }

  String get bankShortName {
    final String bank =
    widget.entry.bankName.toLowerCase();

    if (bank.contains('sbi') ||
        bank.contains('state bank of india')) {
      return 'SBI';
    }

    if (bank.contains('hdfc')) {
      return 'HDFC';
    }

    if (bank.contains('icici')) {
      return 'ICICI';
    }

    return 'BANK';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
      const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(22),

        border: Border.all(
          color:
          const Color(0xFFE8EEF5),
        ),

        boxShadow: [
          BoxShadow(
            color:
            Colors.black.withOpacity(0.045),
            blurRadius: 22,
            offset:
            const Offset(0, 8),
          ),
        ],
      ),

      child: Padding(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [
            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                Container(
                  height: 54,
                  width: 54,

                  decoration: BoxDecoration(
                    gradient:
                    const LinearGradient(
                      colors: [
                        AppTheme.primary,
                        AppTheme.secondary,
                      ],
                    ),

                    borderRadius:
                    BorderRadius.circular(16),
                  ),

                  child: const Icon(
                    Icons.account_balance_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      Text(
                        widget.entry.name,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,

                        style:
                        const TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.w800,
                          color:
                          AppTheme.textDark,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        widget.entry.bankName,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,

                        style:
                        const TextStyle(
                          fontSize: 13,
                          color:
                          Color(0xFF64748B),
                          fontWeight:
                          FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                Container(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFEFF6FF),
                    borderRadius:
                    BorderRadius.circular(10),
                  ),

                  child: Text(
                    bankShortName,
                    style:
                    const TextStyle(
                      fontSize: 11,
                      fontWeight:
                      FontWeight.w800,
                      color:
                      AppTheme.primary,
                    ),
                  ),
                ),

                const SizedBox(width: 3),

                PopupMenuButton<String>(
                  tooltip: 'More options',

                  icon: const Icon(
                    Icons.more_vert_rounded,
                    color:
                    Color(0xFF64748B),
                  ),

                  onSelected: (value) {
                    if (value == 'delete') {
                      widget.onDelete();
                    }
                  },

                  itemBuilder: (context) {
                    return [
                      const PopupMenuItem(
                        value: 'delete',

                        child: Row(
                          children: [
                            Icon(
                              Icons
                                  .delete_outline_rounded,
                              color:
                              Colors.redAccent,
                            ),

                            SizedBox(width: 10),

                            Text(
                              'Delete',
                            ),
                          ],
                        ),
                      ),
                    ];
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,

              padding:
              const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color:
                const Color(0xFFF7FAFD),

                borderRadius:
                BorderRadius.circular(16),

                border: Border.all(
                  color:
                  const Color(0xFFE6EDF5),
                ),
              ),

              child: Row(
                children: [
                  Container(
                    height: 38,
                    width: 38,

                    decoration:
                    BoxDecoration(
                      color:
                      const Color(0xFFE8F2FF),
                      borderRadius:
                      BorderRadius.circular(11),
                    ),

                    child: const Icon(
                      Icons.credit_card_rounded,
                      size: 20,
                      color:
                      AppTheme.secondary,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'Account Number',
                          style:
                          TextStyle(
                            fontSize: 11,
                            fontWeight:
                            FontWeight.w600,
                            color:
                            Color(0xFF94A3B8),
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          hideAccountNumber
                              ? maskedAccountNumber
                              : widget.entry
                              .accountNumber,

                          style:
                          const TextStyle(
                            fontSize: 15,
                            fontWeight:
                            FontWeight.w800,
                            letterSpacing: 1,
                            color:
                            AppTheme.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    tooltip:
                    hideAccountNumber
                        ? 'Show Account Number'
                        : 'Hide Account Number',

                    onPressed: () {
                      setState(() {
                        hideAccountNumber =
                        !hideAccountNumber;
                      });
                    },

                    icon: Icon(
                      hideAccountNumber
                          ? Icons
                          .visibility_outlined
                          : Icons
                          .visibility_off_outlined,

                      color:
                      AppTheme.secondary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            _InfoRow(
              icon:
              Icons.verified_outlined,
              title: 'IFSC Code',
              value:
              widget.entry.ifscCode,
            ),

            const Divider(height: 24),

            _InfoRow(
              icon:
              Icons.location_on_outlined,
              title: 'Address',
              value:
              widget.entry.address,
            ),

            if (widget.entry.phone.isNotEmpty) ...[
              const Divider(height: 24),

              _InfoRow(
                icon:
                Icons.phone_outlined,
                title: 'Phone',
                value:
                widget.entry.phone,
              ),
            ],

            if (widget.entry.email.isNotEmpty) ...[
              const Divider(height: 24),

              _InfoRow(
                icon:
                Icons.email_outlined,
                title: 'Email',
                value:
                widget.entry.email,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        Container(
          height: 36,
          width: 36,

          decoration: BoxDecoration(
            color:
            const Color(0xFFF0F6FF),
            borderRadius:
            BorderRadius.circular(10),
          ),

          child: Icon(
            icon,
            size: 19,
            color:
            AppTheme.secondary,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [
              Text(
                title,
                style:
                const TextStyle(
                  fontSize: 11,
                  fontWeight:
                  FontWeight.w600,
                  color:
                  Color(0xFF94A3B8),
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style:
                const TextStyle(
                  fontSize: 14,
                  fontWeight:
                  FontWeight.w600,
                  color:
                  Color(0xFF334155),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}