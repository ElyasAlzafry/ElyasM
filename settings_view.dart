import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme/app_colors.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({Key? key}) : super(key: key);

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  @override
  Widget build(BuildContext context) {
    bool isArabic = Get.locale?.languageCode == 'ar';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isArabic ? 'الإعدادات ⚙️' : 'Settings ⚙️',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── قسم اللغة ──────────────────────────────────────────
            _buildSectionTitle(isArabic ? 'اللغة والتفضيلات' : 'Language & Preferences'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                boxShadow: isDark ? [] : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.language, color: AppColors.primaryBlue, size: 22),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isArabic ? 'لغة التطبيق' : 'App Language',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isArabic ? 'العربية (الانتقال للإنجليزية)' : 'English (Switch to Arabic)',
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        isArabic ? 'العربية' : 'English',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
                      ),
                      const SizedBox(width: 8),
                      Switch.adaptive(
                        value: !isArabic,
                        activeColor: AppColors.primaryPurple,
                        onChanged: (val) {
                          if (val) {
                            Get.updateLocale(const Locale('en', 'US'));
                          } else {
                            Get.updateLocale(const Locale('ar', 'SA'));
                          }
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ─── قسم إصدار التطبيق ───────────────────────────────────
            _buildSectionTitle(isArabic ? 'حول التطبيق' : 'About App'),
            const SizedBox(height: 12),
            _buildSettingsItem(
              context: context,
              icon: Icons.info_outline,
              iconColor: AppColors.accentOrange,
              title: isArabic ? 'إصدار التطبيق' : 'Application Version',
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.accentOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.accentOrange.withOpacity(0.3)),
                ),
                child: const Text(
                  'v1.0.2 +4',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.accentOrange,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // ─── قسم من نحن ──────────────────────────────────────────
            _buildExpandableTile(
              context: context,
              icon: Icons.people_outline,
              iconColor: AppColors.primaryPurple,
              title: isArabic ? 'من نحن' : 'About Us',
              content: Text(
                isArabic
                    ? 'نحن مطورو منصة هوم فيكس (Home Fixe)، نسعى جاهدين لتقديم أفضل حلول الصيانة المنزلية الذكية بأعلى كفاءة وأمان، مع تسهيل وصول العملاء لأفضل الفنيين والمهندسين في مختلف المجالات.'
                    : 'We are the developers of the Home Fixe platform. We strive to provide the best smart home maintenance solutions with the highest efficiency, security, and convenience, making it easier for clients to reach top-tier technicians and engineers across all maintenance fields.',
                style: const TextStyle(fontSize: 13, height: 1.5, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 12),

            // ─── سياسات التطبيق ──────────────────────────────────────
            _buildExpandableTile(
              context: context,
              icon: Icons.gavel_outlined,
              iconColor: AppColors.accentRed,
              title: isArabic ? 'سياسات وقوانين التطبيق' : 'App Policies & Terms',
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPolicySection(
                    title: isArabic ? '🛡️ سياسة الخصوصية والأمان' : '🛡️ Privacy & Security Policy',
                    desc: isArabic
                        ? 'نحن في هوم فيكس نولي خصوصيتك أهمية قصوى. يتم تشفير جميع بياناتك الشخصية وبيانات موقعك الجغرافي بالكامل، ولا يتم مشاركتها أو بيعها لأي جهة خارجية.'
                        : 'At Home Fixe, we prioritize your privacy. All your personal data and geolocation details are fully encrypted and will never be shared or sold to third parties.',
                  ),
                  _buildPolicySection(
                    title: isArabic ? '🤝 شروط الاستخدام والاتفاق' : '🤝 Terms of Service & Agreement',
                    desc: isArabic
                        ? 'يتعهد الفني بتقديم خدمات صيانة مطابقة لأعلى معايير الجودة والمهنية، ويتعهد العميل بدفع المبالغ المتفق عليها فور إتمام العمل بنجاح. تعتبر المنصة وسيطاً تقنياً لربط الطرفين.'
                        : 'Technicians commit to delivering services meeting the highest standards. Clients commit to paying the agreed-upon fees immediately upon successful completion. The platform acts as a secure coordinator.',
                  ),
                  _buildPolicySection(
                    title: isArabic ? '🚗 سياسة إلغاء الطلبات' : '🚗 Cancellation Policy',
                    desc: isArabic
                        ? 'يمكن للعميل إلغاء الطلب مجاناً وبدون أي رسوم قبل تحرك الفني وتغيير حالته إلى "وصلت للمنزل". في حال الإلغاء المتكرر دون سبب وجيه، قد يتم تعليق الحساب مؤقتاً لضمان الجدية.'
                        : 'Clients can cancel orders free of charge before the technician arrives. Repeated cancellations without a valid reason may lead to temporary account limitation to ensure fair play.',
                  ),
                  _buildPolicySection(
                    title: isArabic ? '⚠️ إخلاء المسؤولية' : '⚠️ Disclaimer Policy',
                    desc: isArabic
                        ? 'نحن نحرص على التحقق من هويات الفنيين وتراخيصهم لضمان سلامتك، ولكن المنصة لا تتحمل مسؤولية الأضرار المباشرة أو غير المباشرة الناتجة عن الأعمال الفنية، ويجب الاتفاق على تفاصيل الضمان محلياً.'
                        : 'We rigorously verify technicians\' credentials for your safety. However, the platform does not assume direct liability for technical faults. Warranty details should be aligned between the technician and client.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // ─── لوجو الفوتر ──────────────────────────────────────────
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.construction_rounded,
                    color: AppColors.primaryBlue.withOpacity(0.3),
                    size: 40,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'هوم فيكس — صيانة ذكية وسريعة',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.withOpacity(0.5),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '© 2026 Home Fixe Inc.',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.withOpacity(0.4),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryBlue,
        ),
      ),
    );
  }

  Widget _buildSettingsItem({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required Widget trailing,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
        boxShadow: isDark ? [] : [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildExpandableTile({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required Widget content,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
        boxShadow: isDark ? [] : [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          childrenPadding: const EdgeInsets.all(16),
          expandedAlignment: Alignment.topRight,
          children: [content],
        ),
      ),
    );
  }

  Widget _buildPolicySection({required String title, required String desc}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primaryBlue),
          ),
          const SizedBox(height: 6),
          Text(
            desc,
            style: const TextStyle(fontSize: 12, height: 1.5, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
