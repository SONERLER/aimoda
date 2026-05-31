import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: _buildHeader()),
          SliverToBoxAdapter(child: _buildStats()),
          SliverToBoxAdapter(child: _buildAISection()),
          SliverToBoxAdapter(child: _buildStyleSection()),
          SliverToBoxAdapter(child: _buildMenuSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  // ── HEADER ──
  Widget _buildHeader() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Arka plan gradient
        Container(
          height: 160,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        // Sağ üst ayarlar
        Positioned(
          top: 50,
          right: 20,
          child: Row(
            children: [
              _IconBtn(icon: Icons.notifications_rounded),
              const SizedBox(width: 10),
              _IconBtn(icon: Icons.settings_rounded),
            ],
          ),
        ),

        // Avatar + isim
        Positioned(
          top: 90,
          left: 0,
          right: 0,
          child: Column(
            children: [
              Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFBE0B), Color(0xFFFF6B6B)],
                  ),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryPink.withOpacity(0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: Colors.white,
                  size: 46,
                ),
              ),
            ],
          ),
        ),

        // Boşluk için yükseklik
        const SizedBox(height: 240),
      ],
    );
  }

  Widget _buildStats() {
    return Container(
      margin: const EdgeInsets.only(top: 56),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // İsim + rozet
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Zeynep Kaya',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome, size: 10, color: Colors.white),
                    const SizedBox(width: 3),
                    Text(
                      'PRO',
                      style: GoogleFonts.dmSans(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '@zeynep.style',
            style: GoogleFonts.dmSans(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),

          // İstatistikler
          Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                _StatItem(value: '85', label: 'Kıyafet'),
                _Divider(),
                _StatItem(value: '12', label: 'Kombin'),
                _Divider(),
                _StatItem(value: '34', label: 'Beğeni'),
                _Divider(),
                _StatItem(value: '148', label: 'Takipçi'),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Profili düzenle butonu
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.primaryPurple.withOpacity(0.4),
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(14),
                color: AppColors.cardLavender.withOpacity(0.5),
              ),
              child: Center(
                child: Text(
                  'Profili Düzenle',
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── AI DENE İSTATİSTİKLERİ ──
  Widget _buildAISection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(title: 'AI Deneme Geçmişim', icon: Icons.auto_awesome),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryPink.withOpacity(0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: _AIStatCard(
                    icon: Icons.checkroom_rounded,
                    value: '47',
                    label: 'Denenen\nKıyafet',
                  ),
                ),
                Container(width: 1, height: 50, color: Colors.white.withOpacity(0.2)),
                Expanded(
                  child: _AIStatCard(
                    icon: Icons.favorite_rounded,
                    value: '23',
                    label: 'Beğenilen\nLook',
                  ),
                ),
                Container(width: 1, height: 50, color: Colors.white.withOpacity(0.2)),
                Expanded(
                  child: _AIStatCard(
                    icon: Icons.shopping_bag_rounded,
                    value: '8',
                    label: 'Satın\nAlınan',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── STİL PROFİLİ ──
  Widget _buildStyleSection() {
    final styles = [
      {'label': 'Minimalist', 'percent': 0.82, 'color': AppColors.primaryPurple},
      {'label': 'Boho', 'percent': 0.65, 'color': AppColors.primaryPink},
      {'label': 'Klasik', 'percent': 0.58, 'color': AppColors.accentCoral},
      {'label': 'Spor Şık', 'percent': 0.41, 'color': AppColors.accentMint},
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(title: 'Stil Profilim', icon: Icons.style_rounded),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: styles.map((s) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            s['label'] as String,
                            style: GoogleFonts.dmSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            '%${((s['percent'] as double) * 100).toInt()}',
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: s['percent'] as double,
                          minHeight: 8,
                          backgroundColor: AppColors.background,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            s['color'] as Color,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ── MENÜ ──
  Widget _buildMenuSection() {
    final menuItems = [
      {
        'icon': Icons.diamond_rounded,
        'label': 'Premium\'a Geç',
        'sub': 'Sınırsız AI deneme hakkı',
        'color': AppColors.accentGold,
        'bg': AppColors.cardYellow,
        'isPremium': true,
      },
      {
        'icon': Icons.notifications_rounded,
        'label': 'Bildirimler',
        'sub': 'Yeni kombin önerileri',
        'color': AppColors.primaryPurple,
        'bg': AppColors.cardLavender,
        'isPremium': false,
      },
      {
        'icon': Icons.lock_rounded,
        'label': 'Gizlilik',
        'sub': 'Hesap görünürlüğü',
        'color': AppColors.accentMint,
        'bg': AppColors.cardMint,
        'isPremium': false,
      },
      {
        'icon': Icons.palette_rounded,
        'label': 'Tema',
        'sub': 'Görünümü kişiselleştir',
        'color': AppColors.primaryPink,
        'bg': AppColors.cardRose,
        'isPremium': false,
      },
      {
        'icon': Icons.help_rounded,
        'label': 'Yardım & Destek',
        'sub': 'SSS ve iletişim',
        'color': AppColors.accentBlue,
        'bg': AppColors.cardBlue,
        'isPremium': false,
      },
      {
        'icon': Icons.logout_rounded,
        'label': 'Çıkış Yap',
        'sub': 'Hesaptan çık',
        'color': AppColors.accentCoral,
        'bg': AppColors.cardRose,
        'isPremium': false,
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(title: 'Hesap', icon: Icons.manage_accounts_rounded),
          const SizedBox(height: 14),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: List.generate(menuItems.length, (i) {
                final item = menuItems[i];
                final isLast = i == menuItems.length - 1;
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: item['bg'] as Color,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                item['icon'] as IconData,
                                color: item['color'] as Color,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['label'] as String,
                                    style: GoogleFonts.dmSans(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: item['isPremium'] == true
                                          ? AppColors.accentGold
                                          : AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    item['sub'] as String,
                                    style: GoogleFonts.dmSans(
                                      fontSize: 11,
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.textLight,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (!isLast)
                      Divider(
                        height: 1,
                        indent: 70,
                        color: AppColors.background,
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ── YARDIMCI WİDGET'LAR ──

class _IconBtn extends StatelessWidget {
  final IconData icon;
  const _IconBtn({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 36,
      color: AppColors.background,
    );
  }
}

class _AIStatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _AIStatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white.withOpacity(0.9), size: 22),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.playfairDisplay(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.dmSans(
            fontSize: 10,
            color: Colors.white.withOpacity(0.8),
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  const _SectionHeader({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primaryPink),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.playfairDisplay(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}