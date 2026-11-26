import 'package:flutter/material.dart';

class AppColors {
  static const Color crema = Color(0xFFF7F3EA);
  static const Color verdeOscuro = Color(0xFF1B4332);
  static const Color verde = Color(0xFF2D6A4F);
  static const Color verdeClaro = Color(0xFFD8E6D5);
  static const Color cafe = Color(0xFF8B5E3C);
  static const Color mostaza = Color(0xFFD99A3C);
  static const Color texto = Color(0xFF243128);

  static const LinearGradient hero = LinearGradient(
    colors: [verdeOscuro, verde, cafe],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient miel = LinearGradient(
    colors: [Color(0xFFF5C96B), Color(0xFFD99A3C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient mezcal = LinearGradient(
    colors: [Color(0xFFB98B5E), Color(0xFF6B4423)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

ThemeData construirTema() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.verde,
      surface: AppColors.crema,
      primary: AppColors.verdeOscuro,
      secondary: AppColors.cafe,
      tertiary: AppColors.mostaza,
    ),
    scaffoldBackgroundColor: AppColors.crema,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.texto),
      bodyLarge: TextStyle(color: AppColors.texto),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        side: BorderSide(color: Color(0xFFE7E0D2)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.verde, width: 2),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.verdeOscuro,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: Colors.white,
      selectedColor: AppColors.verdeClaro,
      side: const BorderSide(color: Color(0xFFDCD4C5)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      labelStyle: const TextStyle(color: AppColors.texto),
    ),
  );
}

class BrandHeader extends StatelessWidget {
  final String? subtitle;

  const BrandHeader({super.key, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: AppColors.verdeOscuro,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.eco, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'RaízMixteca',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.verdeOscuro,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: const TextStyle(fontSize: 12, color: AppColors.cafe),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;

  const SectionTitle({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: AppColors.verdeOscuro,
            height: 1.15,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: const TextStyle(fontSize: 15, color: Color(0xFF5F6B61)),
          ),
        ],
      ],
    );
  }
}
