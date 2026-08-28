import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../core/theme/app_colors.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تعريف بالمنصة'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_outline, size: 60, color: AppColors.primaryBlue),
            const SizedBox(height: 20),
            Text(
              'أهلاً بك في منصة Home Fixe',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDarkPrimary,
                  ),
            ),
            const SizedBox(height: 20),
            _buildInfoCard(
              'ما هي المنصة؟',
              'منصة متكاملة لربط العملاء المحتاجين لخدمات الصيانة المنزلية (سباكة، كهرباء، الخ) بأفضل الفنيين المعتمدين والموثوقين.',
            ),
            _buildInfoCard(
              'كيفية الاستخدام كعميل',
              '1. قم بإنشاء حساب وحدد موقعك بدقة.\n2. تصفح الأقسام والخدمات، واطلب الخدمة المطلوبة.\n3. سيتم إشعار الفنيين واستقبال طلبك.\n4. يمكنك متابعة الطلب والتواصل مع الفني عبر الدردشة الداخلية.',
            ),
            _buildInfoCard(
              'كيفية الاستخدام كفني',
              '1. سجل كفني مع تقديم أوراق الاعتماد.\n2. اشترك في الباقة المناسبة لتفعيل حسابك واستقبال الطلبات.\n3. استقبل الطلبات وقم بالاتفاق مع العميل عبر الدردشة.\n4. قم بتجديد اشتراكك شهرياً لضمان الاستمرارية.',
            ),
            const SizedBox(height: 50),
            // تعديل حجم ولون زر التالي بناءً على الطلب
            Container(
              width: double.infinity,
              height: 65,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [AppColors.primaryBlue, AppColors.primaryPurple],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryBlue.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {
                  Get.offNamed(AppRoutes.ROLE_SELECTION);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'التالي',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkBackground),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textDarkSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
