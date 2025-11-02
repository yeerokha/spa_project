import 'package:flutter/material.dart';
import 'package:spa_project/theme/app_colors.dart';

class ServiceDetailScreen extends StatelessWidget {
  final String title;
  final String icon;
  final Color cardColor;

  const ServiceDetailScreen({super.key, required this.title, required this.icon, required this.cardColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.arrow_back, size: 24)),
                  const SizedBox(width: 16),
                  Expanded(child: Text(title, style: theme.textTheme.headlineSmall)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        'assets/images/image.png',
                        width: double.infinity,
                        height: 280,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(title, style: theme.textTheme.headlineMedium),

                    const SizedBox(height: 12),

                    Text(_getDescription(title), style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary, height: 1.5)),

                    const SizedBox(height: 24),

                    Text('Что входит', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 16),

                    ..._getFeatures(title).map(
                      (feature) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.2), shape: BoxShape.circle),
                              child: Icon(Icons.check, size: 16, color: AppColors.primary),
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Text(feature, style: theme.textTheme.bodyMedium)),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            Container(
              padding: EdgeInsets.only(left: 16, right: 16, top: 12, bottom: MediaQuery.of(context).padding.bottom + 12),
              decoration: BoxDecoration(color: Colors.transparent, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5))]),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: Text('Подробнее', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter', color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDescription(String title) {
    if (title == 'Массажи') {
      return 'Профессиональные массажи для полного расслабления и восстановления. '
          'Наши мастера используют различные техники для достижения максимального эффекта.';
    } else {
      return 'Эксклюзивные SPA-процедуры для вашей красоты и здоровья. '
          'Мы используем только натуральные продукты премиум-класса.';
    }
  }

  List<String> _getFeatures(String title) {
    if (title == 'Массажи') {
      return ['Классический массаж (60 минут)', 'Тайский массаж', 'Спортивный массаж', 'Расслабляющий массаж', 'Массаж горячими камнями'];
    } else {
      return ['Процедуры для лица', 'Обертывания', 'Пилинги', 'Ароматерапия', 'Гидромассажные ванны'];
    }
  }
}
