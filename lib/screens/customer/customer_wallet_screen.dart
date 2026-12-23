import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';

class CustomerWalletScreen extends StatelessWidget {
  const CustomerWalletScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return Column(
          children: [
            Container(
              width: double.infinity,
              color: RecoColors.navyDark,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: const Text(
                'المحفظة',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.white,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Balance card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                        colors: [Color(0xFF1F355A), Color(0xFF111E35)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: RecoColors.gold.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'الرصيد المتاح',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 14,
                                color: RecoColors.textMutedLight,
                              ),
                            ),
                            Icon(Icons.account_balance_wallet_rounded,
                                color: RecoColors.gold),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${state.walletBalance} درهم',
                          style: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: RecoColors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        GoldButton(
                          label: 'شحن الرصيد (+100 درهم)',
                          height: 46,
                          icon: Icons.add_card_rounded,
                          onPressed: () {
                            state.topUpWallet(100);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('تم شحن المحفظة بمبلغ 100 درهم'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'آخر العمليات',
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: RecoColors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...state.transactions.map((t) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: RecoColors.navyCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: RecoColors.navyBorder),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: t.isCredit
                                ? RecoColors.green.withValues(alpha: 0.2)
                                : RecoColors.red.withValues(alpha: 0.18),
                            child: Icon(
                              t.isCredit
                                  ? Icons.arrow_downward_rounded
                                  : Icons.arrow_upward_rounded,
                              color: t.isCredit
                                  ? RecoColors.greenBright
                                  : RecoColors.red,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  t.title,
                                  style: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: RecoColors.white,
                                  ),
                                ),
                                Text(
                                  '${t.subtitle} • ${t.date}',
                                  style: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 12,
                                    color: RecoColors.textMutedLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${t.isCredit ? '+' : '-'}${t.amount} د.إ',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: t.isCredit
                                  ? RecoColors.greenBright
                                  : RecoColors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
