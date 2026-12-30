import '../auth/token_storage.dart';
import '../auth/auth_remote_datasource.dart';
import '../auth/dio_client.dart';
import '../auth/sign_in_screen.dart';
import '../../core/auth/auth_session.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_buy_flutter/core/constants/app_colors.dart';
import 'about_us_screen.dart';
import 'cache_screen.dart';
import 'contact_us_screen.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? const Color(0xFF161412) : KovaColors.background;
    final cardColor = isDarkMode ? const Color(0xFF231F1C) : KovaColors.surfaceContainerLowest;
    final textColor = isDarkMode ? KovaColors.surface : KovaColors.charcoal;
    final subTextColor = isDarkMode ? KovaColors.mutedClay : KovaColors.outline;
    final borderColor = isDarkMode ? Colors.white12 : KovaColors.outlineVariant;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: Text(
          'My Profile',
          style: GoogleFonts.playfairDisplay(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: isDarkMode ? Colors.white10 : KovaColors.surfaceContainer,
              child: IconButton(
                icon: Icon(Icons.settings_outlined, size: 20, color: textColor),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: KovaColors.primary, width: 1.5),
              ),
              child: const CircleAvatar(
                radius: 44,
                backgroundColor: KovaColors.clayTint,
                backgroundImage: AssetImage('assets/images/maya_lin_avatar.png'),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              AuthSession.instance.userName.value,
              style: GoogleFonts.playfairDisplay(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AuthSession.instance.userEmail.value,
              style: GoogleFonts.inter(fontSize: 13, color: subTextColor),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: textColor,
                side: BorderSide(color: borderColor),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              ),
              child: Text(
                'Edit Profile',
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _statItem('12', 'Orders', textColor, subTextColor),
                  _verticalDivider(borderColor),
                  _statItem('8', 'Wishlist', textColor, subTextColor),
                  _verticalDivider(borderColor),
                  _statItem('5', 'Reviews', textColor, subTextColor),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: Row(
                      children: [
                        Icon(Icons.dark_mode_outlined, size: 20, color: subTextColor),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            'Dark Mode',
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: textColor,
                            ),
                          ),
                        ),
                        Switch(
                          value: isDarkMode,
                          activeThumbColor: KovaColors.primary,
                          onChanged: onDarkModeChanged,
                        ),
                      ],
                    ),
                  ),
                  _menuDivider(borderColor),
                  _menuTile(
                    Icons.cleaning_services_outlined,
                    'Cache',
                    textColor,
                    subTextColor,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CacheScreen()),
                    ),
                  ),
                  _menuDivider(borderColor),
                  _menuTile(
                    Icons.info_outline,
                    'About Us',
                    textColor,
                    subTextColor,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AboutUsScreen()),
                    ),
                  ),
                  _menuDivider(borderColor),
                  _menuTile(
                    Icons.headset_mic_outlined,
                    'Contact Us',
                    textColor,
                    subTextColor,
                        () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ContactUsScreen()),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  AuthSession.instance.logout();
                  if (!context.mounted) return;
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => SignInScreen(authDataSource: AuthRemoteDataSource(DioClient(TokenStorage()).dio, TokenStorage()))),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout, size: 18),
                label: Text(
                  'Logout',
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDarkMode
                      ? KovaColors.primary.withValues(alpha: 0.2)
                      : KovaColors.primaryContainer,
                  foregroundColor: KovaColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String count, String label, Color textColor, Color subTextColor) {
    return Column(
      children: [
        Text(
          count,
          style: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: subTextColor)),
      ],
    );
  }

  Widget _verticalDivider(Color color) {
    return Container(width: 1, height: 32, color: color);
  }

  Widget _menuDivider(Color color) {
    return Divider(color: color, height: 1, indent: 16, endIndent: 16);
  }

  Widget _menuTile(
      IconData icon,
      String title,
      Color textColor,
      Color subTextColor,
      VoidCallback onTap,
      ) {
    return ListTile(
      leading: Icon(icon, size: 20, color: subTextColor),
      title: Text(
        title,
        style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500, color: textColor),
      ),
      trailing: Icon(Icons.chevron_right, size: 20, color: subTextColor),
      onTap: onTap,
    );
  }
}


