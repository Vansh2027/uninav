import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _voiceGuidance = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F0),
      body: Column(
        children: [
          // App bar
          Container(
            color: const Color(0xFF1B2838),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'UNINAV',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white54, width: 1.5),
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),

                    // Title
                    Text(
                      'SETTINGS',
                      style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF1B2838),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'System configuration and preferences',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: const Color(0xFF6B7280),
                      ),
                    ),

                    const SizedBox(height: 36),

                    // Section 01 - Map Preferences
                    _buildSectionHeader('MAP PREFERENCES', 'SECTION 01'),
                    const SizedBox(height: 12),
                    _buildSettingsTile(
                      icon: Icons.download,
                      title: 'Download Offline Maps',
                      hasChevron: true,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Offline maps download — coming soon',
                              style: GoogleFonts.inter(),
                            ),
                            backgroundColor: const Color(0xFF1B2838),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1, indent: 56),
                    _buildSettingsTile(
                      icon: Icons.record_voice_over,
                      title: 'Voice Guidance',
                      trailing: Switch(
                        value: _voiceGuidance,
                        onChanged: (v) =>
                            setState(() => _voiceGuidance = v),
                        activeColor: const Color(0xFF8B3A1A),
                        activeTrackColor:
                            const Color(0xFF8B3A1A).withOpacity(0.4),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Section 02 - Account
                    _buildSectionHeader('ACCOUNT', 'SECTION 02'),
                    const SizedBox(height: 12),
                    _buildSettingsTile(
                      icon: Icons.person,
                      title: 'Profile Information',
                      subtitle: 'AUTHENTICATED VIA INSTITUTIONAL SSO',
                      hasChevron: true,
                      onTap: () {},
                    ),

                    const SizedBox(height: 32),

                    // Section 03 - System
                    _buildSectionHeader('SYSTEM', 'SECTION 03'),
                    const SizedBox(height: 12),
                    _buildSettingsTile(
                      icon: Icons.dark_mode,
                      title: 'Dark Mode',
                      trailing: Switch(
                        value: _darkMode,
                        onChanged: (v) => setState(() => _darkMode = v),
                        activeColor: const Color(0xFF8B3A1A),
                        activeTrackColor:
                            const Color(0xFF8B3A1A).withOpacity(0.4),
                      ),
                    ),
                    const Divider(height: 1, indent: 56),
                    _buildSettingsTile(
                      icon: Icons.accessibility_new,
                      title: 'Accessibility Options',
                      hasChevron: true,
                      onTap: () {},
                    ),

                    const SizedBox(height: 60),

                    // Footer
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 1,
                            color: const Color(0xFFE5E7EB),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'V2.4.0_CORE',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 2,
                              color: const Color(0xFF1B2838),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'INSTITUTIONAL MAPPING SYSTEMS GROUP',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              letterSpacing: 1,
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom nav
          _buildBottomNav(),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(width: 3, height: 20, color: const Color(0xFF1B2838)),
            const SizedBox(width: 10),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
                color: const Color(0xFF1B2838),
              ),
            ),
          ],
        ),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            letterSpacing: 1,
            color: const Color(0xFF9CA3AF),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    bool hasChevron = false,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFF6B7280), size: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF1B2838),
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1,
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) trailing,
              if (hasChevron)
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF9CA3AF),
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1B2838),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.explore, 'EXPLORE', false),
              _navItem(Icons.directions_walk, 'ROUTES', false),
              _navItem(Icons.layers, 'MAPS', false),
              _navItem(Icons.person, 'ACCOUNT', true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active) {
    return GestureDetector(
      onTap: () {
        if (label == 'EXPLORE') {
          Navigator.pop(context);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFF8B3A1A).withOpacity(0.2)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: active
                  ? const Color(0xFFE8772E)
                  : const Color(0xFF6B7280),
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
              color: active ? Colors.white : const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}
