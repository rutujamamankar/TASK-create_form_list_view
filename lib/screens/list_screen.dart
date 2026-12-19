import 'package:flutter/material.dart';
import '../models/bank_entry.dart';
import '../theme/app_theme.dart';
import '../widgets/bank_entry_card.dart';
import 'form_screen.dart';
class ListScreen extends StatefulWidget {
  final BankEntry? newEntry;
  final bool showSubmittedMessage;
  const ListScreen({
    super.key,
    this.newEntry,
    this.showSubmittedMessage = false,
  });

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen>
    with SingleTickerProviderStateMixin {
  static final List<BankEntry> entries = [];
  final TextEditingController searchController =
  TextEditingController();
  String selectedFilter = 'All';
  late AnimationController animationController;
  @override
  void initState() {
    super.initState();
    if (widget.newEntry != null) {
      entries.add(widget.newEntry!);
    }
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    animationController.forward();
    searchController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    if (widget.showSubmittedMessage) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: Colors.white,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Form submitted successfully!',
                  ),
                ),
              ],
            ),
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 3),
          ),
        );
      });
    }
  }
  @override
  void dispose() {
    searchController.dispose();
    animationController.dispose();

    super.dispose();
  }
  List<BankEntry> get filteredEntries {
    final String searchText =
    searchController.text.trim().toLowerCase();

    return entries.where((entry) {
      final bool matchesSearch =
          entry.name.toLowerCase().contains(searchText) ||
              entry.bankName.toLowerCase().contains(searchText) ||
              entry.ifscCode.toLowerCase().contains(searchText);

      final bool matchesFilter =
          selectedFilter == 'All' ||
              _getBankCategory(entry.bankName) ==
                  selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }
  String _getBankCategory(String bankName) {
    final String bank = bankName.toLowerCase();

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

    return 'Other';
  }
  int get uniqueBankCount {
    final Set<String> banks = {};

    for (final entry in entries) {
      banks.add(
        entry.bankName.trim().toLowerCase(),
      );
    }

    return banks.length;
  }

  void deleteEntry(BankEntry entry) {
    setState(() {
      entries.remove(entry);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(
              Icons.delete_outline_rounded,
              color: Colors.white,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Bank entry deleted successfully',
              ),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }
  void addAnotherEntry() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const FormScreen(),
      ),
    );
  }
  void goBackToForm() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const FormScreen(),
      ),
    );
  }
  void clearSearch() {
    searchController.clear();

    setState(() {
      selectedFilter = 'All';
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<BankEntry> visibleEntries =
        filteredEntries;

    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(
          tooltip: 'Back to Form',
          onPressed: goBackToForm,
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppTheme.primary,
            size: 25,
          ),
        ),

        titleSpacing: 0,

        title: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    AppTheme.primary,
                    AppTheme.secondary,
                  ],
                ),
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.account_balance_rounded,
                color: Colors.white,
                size: 21,
              ),
            ),

            const SizedBox(width: 11),

            const Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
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
                  'Submitted Accounts',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ],
        ),

        actions: [
          Container(
            margin:
            const EdgeInsets.only(right: 16),
            padding:
            const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius:
              BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.folder_outlined,
                  size: 17,
                  color: AppTheme.secondary,
                ),

                const SizedBox(width: 6),

                Text(
                  '${entries.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),


      floatingActionButton:
      FloatingActionButton.extended(
        onPressed: addAnotherEntry,
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        icon: const Icon(
          Icons.add_rounded,
        ),
        label: const Text(
          'Add New Entry',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isDesktop =
                constraints.maxWidth >= 850;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth:
                  isDesktop ? 1050 : 700,
                ),

                child: entries.isEmpty
                    ? _EmptyState(
                  onAdd: addAnotherEntry,
                )
                    : ListView(
                  padding:
                  EdgeInsets.fromLTRB(
                    isDesktop ? 30 : 18,
                    24,
                    isDesktop ? 30 : 18,
                    110,
                  ),

                  children: [
                    const Text(
                      'Bank Accounts',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                        FontWeight.w800,
                        color:
                        AppTheme.textDark,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Manage and monitor your submitted account records.',
                      style: TextStyle(
                        fontSize: 14,
                        color:
                        Color(0xFF64748B),
                      ),
                    ),

                    const SizedBox(height: 24),

                    _DashboardSection(
                      totalAccounts:
                      entries.length,
                      banksUsed:
                      uniqueBankCount,
                      isDesktop:
                      isDesktop,
                    ),

                    const SizedBox(height: 24),

                    Container(
                      decoration:
                      BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius
                            .circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withValues(
                              alpha: 0.04,
                            ),
                            blurRadius: 18,
                            offset:
                            const Offset(
                              0,
                              6,
                            ),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller:
                        searchController,
                        decoration:
                        InputDecoration(
                          hintText:
                          'Search by name, bank or IFSC...',

                          prefixIcon:
                          const Icon(
                            Icons
                                .search_rounded,
                            color:
                            AppTheme
                                .secondary,
                          ),

                          suffixIcon:
                          searchController
                              .text
                              .isNotEmpty
                              ? IconButton(
                            onPressed:
                            clearSearch,
                            icon:
                            const Icon(
                              Icons
                                  .close_rounded,
                            ),
                          )
                              : null,

                          border:
                          InputBorder.none,

                          contentPadding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 18,
                            vertical: 18,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Filter by Bank',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                        FontWeight.w700,
                        color:
                        AppTheme.textDark,
                      ),
                    ),

                    const SizedBox(height: 10),

                    SingleChildScrollView(
                      scrollDirection:
                      Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterChip(
                            label: 'All',
                            icon: Icons
                                .grid_view_rounded,
                            selected:
                            selectedFilter ==
                                'All',
                            onTap: () {
                              setState(() {
                                selectedFilter =
                                'All';
                              });
                            },
                          ),

                          const SizedBox(
                            width: 8,
                          ),

                          _FilterChip(
                            label: 'SBI',
                            icon: Icons
                                .account_balance_rounded,
                            selected:
                            selectedFilter ==
                                'SBI',
                            onTap: () {
                              setState(() {
                                selectedFilter =
                                'SBI';
                              });
                            },
                          ),

                          const SizedBox(
                            width: 8,
                          ),

                          _FilterChip(
                            label: 'HDFC',
                            icon: Icons
                                .account_balance_rounded,
                            selected:
                            selectedFilter ==
                                'HDFC',
                            onTap: () {
                              setState(() {
                                selectedFilter =
                                'HDFC';
                              });
                            },
                          ),

                          const SizedBox(
                            width: 8,
                          ),

                          _FilterChip(
                            label: 'ICICI',
                            icon: Icons
                                .account_balance_rounded,
                            selected:
                            selectedFilter ==
                                'ICICI',
                            onTap: () {
                              setState(() {
                                selectedFilter =
                                'ICICI';
                              });
                            },
                          ),

                          const SizedBox(
                            width: 8,
                          ),

                          _FilterChip(
                            label: 'Other',
                            icon: Icons
                                .more_horiz_rounded,
                            selected:
                            selectedFilter ==
                                'Other',
                            onTap: () {
                              setState(() {
                                selectedFilter =
                                'Other';
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        const Icon(
                          Icons
                              .list_alt_rounded,
                          size: 20,
                          color:
                          AppTheme
                              .secondary,
                        ),

                        const SizedBox(
                          width: 8,
                        ),

                        Text(
                          '${visibleEntries.length} ${visibleEntries.length == 1 ? 'account' : 'accounts'} found',
                          style:
                          const TextStyle(
                            fontSize: 14,
                            fontWeight:
                            FontWeight.w700,
                            color:
                            AppTheme
                                .textDark,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),


                    if (visibleEntries.isEmpty)
                      _NoSearchResult(
                        onClear: () {
                          clearSearch();
                        },
                      ),

                    if (visibleEntries.isNotEmpty)
                      ...List.generate(
                        visibleEntries.length,
                            (index) {
                          final BankEntry
                          entry =
                          visibleEntries[
                          index];

                          return AnimatedBuilder(
                            animation:
                            animationController,

                            builder:
                                (
                                context,
                                child,
                                ) {
                              final double
                              animationValue =
                              Curves
                                  .easeOut
                                  .transform(
                                (animationController
                                    .value -
                                    (index *
                                        0.08))
                                    .clamp(
                                  0.0,
                                  1.0,
                                ),
                              );

                              return Opacity(
                                opacity:
                                animationValue,
                                child:
                                Transform
                                    .translate(
                                  offset:
                                  Offset(
                                    0,
                                    20 *
                                        (1 -
                                            animationValue),
                                  ),
                                  child: child,
                                ),
                              );
                            },

                            child:
                            BankEntryCard(
                              key: ValueKey(
                                entry,
                              ),
                              entry: entry,
                              onDelete: () =>
                                  deleteEntry(
                                    entry,
                                  ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DashboardSection extends StatelessWidget {
  final int totalAccounts;
  final int banksUsed;
  final bool isDesktop;

  const _DashboardSection({
    required this.totalAccounts,
    required this.banksUsed,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _DashboardCard(
            title: 'Accounts',
            value: '$totalAccounts',
            subtitle: 'Total accounts',
            icon: Icons.credit_card_rounded,
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: _DashboardCard(
            title: 'Banks Used',
            value: '$banksUsed',
            subtitle: 'Unique banks',
            icon: Icons
                .account_balance_rounded,
          ),
        ),
      ],
    );
  }
}
class _DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;

  const _DashboardCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.04,
            ),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),

      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              gradient:
              const LinearGradient(
                colors: [
                  AppTheme.primary,
                  AppTheme.secondary,
                ],
              ),
              borderRadius:
              BorderRadius.circular(15),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight:
                    FontWeight.w800,
                    color:
                    AppTheme.textDark,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight:
                    FontWeight.w700,
                    color:
                    Color(0xFF475569),
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    color:
                    Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(
        duration:
        const Duration(milliseconds: 220),

        padding:
        const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: selected
              ? AppTheme.primary
              : Colors.white,

          borderRadius:
          BorderRadius.circular(30),

          border: Border.all(
            color: selected
                ? AppTheme.primary
                : const Color(0xFFE2E8F0),
          ),

          boxShadow: selected
              ? [
            BoxShadow(
              color: AppTheme.primary
                  .withValues(
                alpha: 0.18,
              ),
              blurRadius: 10,
              offset:
              const Offset(0, 4),
            ),
          ]
              : null,
        ),

        child: Row(
          children: [
            Icon(
              icon,
              size: 17,
              color: selected
                  ? Colors.white
                  : AppTheme.secondary,
            ),

            const SizedBox(width: 7),

            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight:
                FontWeight.w700,
                color: selected
                    ? Colors.white
                    : AppTheme.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _NoSearchResult extends StatelessWidget {
  final VoidCallback onClear;

  const _NoSearchResult({
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),

      margin:
      const EdgeInsets.only(bottom: 20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.04,
            ),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        children: [
          Container(
            height: 70,
            width: 70,

            decoration: BoxDecoration(
              color:
              const Color(0xFFEFF6FF),
              borderRadius:
              BorderRadius.circular(22),
            ),

            child: const Icon(
              Icons.search_off_rounded,
              size: 35,
              color:
              AppTheme.secondary,
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'No Matching Accounts',
            style: TextStyle(
              fontSize: 19,
              fontWeight:
              FontWeight.w800,
              color:
              AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Try another name, bank or filter.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color:
              Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 18),

          OutlinedButton(
            onPressed: onClear,
            child: const Text(
              'Clear Search & Filter',
            ),
          ),
        ],
      ),
    );
  }
}
class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyState({
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:
        const EdgeInsets.all(30),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [
            Container(
              height: 100,
              width: 100,

              decoration: BoxDecoration(
                color:
                const Color(0xFFEFF6FF),
                borderRadius:
                BorderRadius.circular(30),
              ),

              child: const Icon(
                Icons.folder_open_rounded,
                size: 48,
                color:
                AppTheme.secondary,
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'No Bank Entries Yet',
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.w800,
                color:
                AppTheme.textDark,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Submit your first bank account form\nto see the record here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color:
                Color(0xFF64748B),
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: onAdd,

              style:
              ElevatedButton.styleFrom(
                minimumSize:
                const Size(200, 52),
              ),

              icon: const Icon(
                Icons.add_rounded,
              ),

              label: const Text(
                'Add First Entry',
              ),
            ),
          ],
        ),
      ),
    );
  }
}