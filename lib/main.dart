import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'hacks_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => HacksProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primarySeedColor = Colors.deepPurple;

    final TextTheme appTextTheme = TextTheme(
      displayLarge: GoogleFonts.oswald(
        fontSize: 57,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: GoogleFonts.roboto(fontSize: 22, fontWeight: FontWeight.w500),
      bodyMedium: GoogleFonts.openSans(fontSize: 14),
      headlineSmall: GoogleFonts.oswald(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );

    final ThemeData theme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.dark,
      ),
      textTheme: appTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        titleTextStyle: GoogleFonts.oswald(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: primarySeedColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );

    return MaterialApp(
      title: 'Test Hacks',
      theme: theme,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final hacksProvider = Provider.of<HacksProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Test Hacks')),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const NetworkImage(
              'https://www.transparenttextures.com/patterns/dark-matter.png',
            ),
            repeat: ImageRepeat.repeat,
            colorFilter: ColorFilter.mode(
              Colors.black.withAlpha(128),
              BlendMode.dstATop,
            ),
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildStatsGrid(context, hacksProvider),
            const SizedBox(height: 24),
            _buildHackCard(
              context: context,
              title: 'God Mode',
              subtitle: 'Vida infinita',
              icon: Icons.favorite,
              value: hacksProvider.gameValues?.health == 999999,
              onChanged: (value) => hacksProvider.setGodMode(value),
            ),
            _buildHackCard(
              context: context,
              title: 'Infinite Coins',
              subtitle: 'Monedas infinitas',
              icon: Icons.monetization_on,
              value: hacksProvider.gameValues?.coins == 999999,
              onChanged: (value) => hacksProvider.setInfiniteCoins(value),
            ),
            _buildHackCard(
              context: context,
              title: 'Max Speed',
              subtitle: 'Velocidad x5',
              icon: Icons.speed,
              value: hacksProvider.gameValues?.speed == 5.0,
              onChanged: (value) => hacksProvider.setMaxSpeed(value),
            ),
            _buildHackCard(
              context: context,
              title: 'Unlimited Energy',
              subtitle: 'Energía ilimitada',
              icon: Icons.flash_on,
              value: hacksProvider.gameValues?.energy == 100,
              onChanged: (value) => hacksProvider.setUnlimitedEnergy(value),
            ),
            _buildHackCard(
              context: context,
              title: 'Instant XP',
              subtitle: 'Aumenta la experiencia',
              icon: Icons.trending_up,
              value: false,
              onChanged: (value) => hacksProvider.setInstantXp(value),
            ),
            _buildHackCard(
              context: context,
              title: 'Unlock All Levels',
              subtitle: 'Desbloquea todos los niveles',
              icon: Icons.key,
              value: hacksProvider.gameValues?.unlockedLevels == 99,
              onChanged: (value) => hacksProvider.unlockAllLevels(value),
            ),
            _buildHackCard(
              context: context,
              title: 'No Cooldown',
              subtitle: 'Elimina el tiempo de espera de las habilidades',
              icon: Icons.timer_off,
              value: hacksProvider.gameValues?.skillCooldown == 0,
              onChanged: (value) => hacksProvider.setNoCooldown(value),
            ),
            _buildHackCard(
              context: context,
              title: 'Infinite Diamonds',
              subtitle: 'Diamantes infinitos',
              icon: Icons.diamond,
              value: hacksProvider.gameValues?.diamonds == 99999,
              onChanged: (value) => hacksProvider.setInfiniteDiamonds(value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, HacksProvider hacksProvider) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.grey[850]?.withAlpha(204),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Estadísticas del Juego',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                _buildStatItem(
                  'Vida',
                  hacksProvider.gameValues?.health.toString() ?? 'N/A',
                  Icons.favorite,
                  Colors.red,
                ),
                _buildStatItem(
                  'Monedas',
                  hacksProvider.gameValues?.coins.toString() ?? 'N/A',
                  Icons.monetization_on,
                  Colors.yellow,
                ),
                _buildStatItem(
                  'Velocidad',
                  hacksProvider.gameValues?.speed.toString() ?? 'N/A',
                  Icons.speed,
                  Colors.blue,
                ),
                _buildStatItem(
                  'Energía',
                  hacksProvider.gameValues?.energy.toString() ?? 'N/A',
                  Icons.flash_on,
                  Colors.orange,
                ),
                _buildStatItem(
                  'XP',
                  hacksProvider.gameValues?.xp.toString() ?? 'N/A',
                  Icons.trending_up,
                  Colors.green,
                ),
                _buildStatItem(
                  'Nivel',
                  hacksProvider.gameValues?.unlockedLevels.toString() ?? 'N/A',
                  Icons.key,
                  Colors.purple,
                ),
                _buildStatItem(
                  'Cooldown',
                  hacksProvider.gameValues?.skillCooldown.toString() ?? 'N/A',
                  Icons.timer,
                  Colors.cyan,
                ),
                _buildStatItem(
                  'Diamantes',
                  hacksProvider.gameValues?.diamonds.toString() ?? 'N/A',
                  Icons.diamond,
                  Colors.lightBlue,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.roboto(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHackCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      color: Colors.grey[800]?.withAlpha(230),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.secondary),
        title: Text(
          title,
          style: GoogleFonts.oswald(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle, style: GoogleFonts.roboto()),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: Theme.of(
            context,
          ).colorScheme.primary.withAlpha(128),
          activeColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
