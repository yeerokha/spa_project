import 'package:flutter/material.dart';

class InterestingItem {
  final String title;
  final String description;
  final String imagePath;
  final Color color;

  const InterestingItem({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.color,
  });

  static List<InterestingItem> getMockItems() {
    return [
      const InterestingItem(
        title: 'Тайский массаж',
        description: 'Традиционная техника для гибкости и энергии',
        imagePath: 'assets/images/image.png',
        color: Color(0xFFF4E4C1),
      ),
      const InterestingItem(
        title: 'Горячие камни',
        description: 'Глубокое расслабление с вулканическими камнями',
        imagePath: 'assets/images/image.png',
        color: Color(0xFFE8F5E0),
      ),
      const InterestingItem(
        title: 'Ароматерапия',
        description: 'Массаж с эфирными маслами для гармонии',
        imagePath: 'assets/images/image.png',
        color: Color(0xFFFFE4E8),
      ),
      const InterestingItem(
        title: 'Спортивный массаж',
        description: 'Восстановление мышц после тренировок',
        imagePath: 'assets/images/image.png',
        color: Color(0xFFE3F2FD),
      ),
      const InterestingItem(
        title: 'Антистресс',
        description: 'Комплекс процедур для снятия напряжения',
        imagePath: 'assets/images/image.png',
        color: Color(0xFFFFF3E0),
      ),
    ];
  }
}
