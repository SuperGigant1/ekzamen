import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/day_header.dart';
import '../../widgets/order_item.dart';

class StatisticsTab extends StatelessWidget {
  const StatisticsTab({super.key});

  void _showOrderInfo(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Детали заказа')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
      children: [
        const DayHeader(date: '07 декабря', summary: '16 заказов, 2 900 ₽'),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => _showOrderInfo(context),
          child: const OrderItem(
            time: '16:21 - 00:00',
            address: 'Нахимовский проспект,\nд.29, кв.55',
            price: '290 ₽',
          ),
        ),
        GestureDetector(
          onTap: () => _showOrderInfo(context),
          child: const OrderItem(
            time: '16:21 - 00:00',
            address: 'Нахимовский проспект,\nд.29, кв.55',
            price: '290 ₽',
          ),
        ),
        GestureDetector(
          onTap: () => _showOrderInfo(context),
          child: const OrderItem(
            time: '16:21 - 00:00',
            address: 'Нахимовский проспект,\nд.29, кв.55',
            price: '290 ₽',
          ),
        ),
        const Divider(color: Color(0xFF1A1A1A), height: 40),
        const DayHeader(date: '06 декабря', summary: '16 заказов, 2 900 ₽'),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => _showOrderInfo(context),
          child: const OrderItem(
            time: '16:21 - 00:00',
            address: 'Нахимовский проспект,\nд.29, кв.55',
            price: '290 ₽',
          ),
        ),
        GestureDetector(
          onTap: () => _showOrderInfo(context),
          child: const OrderItem(
            time: '16:21 - 00:00',
            address: 'Нахимовский проспект,\nд.29, кв.55',
            price: '290 ₽',
          ),
        ),
      ],
    );
  }
}