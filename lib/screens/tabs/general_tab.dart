import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class GeneralTab extends StatefulWidget {
  const GeneralTab({super.key});

  @override
  State<GeneralTab> createState() => _GeneralTabState();
}

class _GeneralTabState extends State<GeneralTab> {
  bool _isHomeZone = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          const SizedBox(height: 32),
          const CircleAvatar(
            radius: 62,
            backgroundColor: AppColors.cardDark,
            backgroundImage: NetworkImage(
              'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&auto=format&fit=crop&q=80',
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Никита Смирнов',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 24),
          const Text(
            '4,6',
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.w200,
              height: 1.0,
              letterSpacing: -2,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'рейтинг',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 48),
          const Text(
            'Район для работы',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () => setState(() => _isHomeZone = true),
                child: Row(
                  children: [
                    Text(
                      'Домашняя зона',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: _isHomeZone ? FontWeight.w600 : FontWeight.w400,
                        color: _isHomeZone ? Colors.white : Colors.white54,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (_isHomeZone)
                      const Icon(Icons.check, color: AppColors.accent, size: 20),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => _isHomeZone = false),
                child: Row(
                  children: [
                    Text(
                      'Моя локация',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: !_isHomeZone ? FontWeight.w600 : FontWeight.w400,
                        color: !_isHomeZone ? Colors.white : Colors.white54,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (!_isHomeZone)
                      const Icon(Icons.check, color: AppColors.accent, size: 20),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}