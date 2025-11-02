import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:spa_project/screen/home_screen/widgets/subscription_modal.dart';
import 'package:spa_project/theme/app_colors.dart';
import 'package:spa_project/models/interesting_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  void _showSubscriptionModal(BuildContext context) {
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent, isScrollControlled: true, builder: (context) => const SubscriptionModal());
  }

  void _showBookingSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Бронирование доступно с 10:00 до 13:00'), duration: Duration(seconds: 3)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              _buildHeader(context),
              const SizedBox(height: 16),
              _buildSubscriptionCard(context),
              const SizedBox(height: 20),
              _buildBookingSection(context),
              const SizedBox(height: 24),
              _buildServicesSection(context),
              const SizedBox(height: 24),
              _buildInterestingSection(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Нет абонемента', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary)),
              const SizedBox(height: 4),
              Row(spacing: 4, children: [Text('Байтурсынова / Сатпаева', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter')), Icon(Icons.keyboard_arrow_down, size: 16)]),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Row(spacing: 8, children: [Text('0 баланс', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter')), Image.asset('assets/images/bitcoin.png')]),
        ),
        const SizedBox(width: 8),
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(child: SvgPicture.asset('assets/svg_images/notification.svg')),
              Positioned(top: 9, left: 9, right: 21, bottom: 21, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.red, shape: BoxShape.circle))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubscriptionCard(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => _showSubscriptionModal(context),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFFFF4E0), Color(0xFFFFE5B4)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(right: 0, top: 0, bottom: 0, child: Image.asset('assets/images/relaxing-spa-banner.png', fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16).copyWith(left: 12),
              child: Column(
                spacing: 33,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Выбери свой ритм:\n3, 6 или 12 месяцев\nбезмятежности', style: theme.textTheme.headlineMedium),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Text('Купить абонемент', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingSection(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(spacing: 8, children: [SvgPicture.asset('assets/svg_images/sun.svg'), Text('Сегодня в ISLA Spa', style: theme.textTheme.titleSmall)]),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(value: 0.65, minHeight: 8, backgroundColor: Colors.grey[300], valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryDark)),
                ),
              ),
              const SizedBox(width: 12),
              Text('65%', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter')),
            ],
          ),
          const SizedBox(height: 12),
          Text('Комфортное время для посещения', style: theme.textTheme.bodySmall),
          const SizedBox(height: 12),
          Text('Оптимально с 10:00 до 13:00', style: theme.textTheme.labelMedium),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _showBookingSnackBar,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,

                padding: EdgeInsets.symmetric(vertical: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: Text('Бронировать', style: theme.textTheme.labelMedium?.copyWith(fontFamily: 'Inter', color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesSection(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Отдельные услуги', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildServiceCard(context, 'Массажи', 'assets/svg_images/hand_heart.svg', Color(0xFFF4E4C1))),
            const SizedBox(width: 12),
            Expanded(child: _buildServiceCard(context, 'SPA-процедуры', 'assets/svg_images/flower_lotus.svg', Color(0xFFE8F5E0))),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceCard(BuildContext context, String title, String icon, Color color) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        context.push('/service-detail', extra: {'title': title, 'icon': icon, 'cardColor': color});
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16.0),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
        child: Column(
          spacing: 24,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(padding: EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: SvgPicture.asset(icon, width: 24, height: 24)),
            Text(title, style: theme.textTheme.titleSmall),
          ],
        ),
      ),
    );
  }

  Widget _buildInterestingSection(BuildContext context) {
    final theme = Theme.of(context);
    final items = InterestingItem.getMockItems();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Интересное сейчас', style: theme.textTheme.headlineSmall),
            GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  Text('Смотреть все', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary, fontFamily: 'Inter')),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_forward, color: AppColors.primary, size: 16),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(height: 240, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: items.length, itemBuilder: (context, index) => _buildInterestingCard(context, items[index]))),
        const SizedBox(height: 16),
        SizedBox(height: 240, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: items.length, itemBuilder: (context, index) => _buildInterestingCard(context, items[index]))),
      ],
    );
  }

  Widget _buildInterestingCard(BuildContext context, InterestingItem item) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 280,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              decoration: BoxDecoration(color: item.color, borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
              child: ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(20)), child: Image.asset(item.imagePath, width: double.infinity, height: 140, fit: BoxFit.cover)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: theme.textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Text(item.description, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
