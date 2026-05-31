import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/feature_banner.dart';
import '../widgets/combo_card.dart';
import '../widgets/influencer_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildSearchBar(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: FeatureBanner(),
              ),
              _buildSectionHeader('Bugünün Kombini', 'TÜMÜ'),
              _buildCombos(),
              _buildSectionHeader('Influencer Seçimleri', 'TÜMÜ'),
              _buildInfluencers(),
              _buildSectionHeader('Dolabım', 'TÜMÜ'),
              _buildWardrobe(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
              ),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.person_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'İYİ GÜNLER,',
                style: GoogleFonts.dmSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                  letterSpacing: 1.5,
                ),
              ),
              Row(
                children: [
                  Text(
                    'Zeynep',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.auto_awesome,
                    size: 18,
                    color: AppColors.accentGold,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            const Icon(
              Icons.search_rounded,
              color: AppColors.textSecondary,
              size: 20,
            ),
            const SizedBox(width: 10),
            Text(
              'Kombin, stil, influencer ara...',
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.cardLavender,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.textLight.withOpacity(0.4),
                width: 1,
              ),
            ),
            child: Text(
              action,
              style: GoogleFonts.dmSans(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCombos() {
    final combos = [
      {
        'title': 'Günlük Şık',
        'price': '₺1.299',
        'color': AppColors.cardRose,
        'icon': Icons.checkroom_rounded,
        'iconColor': AppColors.primaryPink,
      },
      {
        'title': 'Ofis Stili',
        'price': '₺2.450',
        'color': AppColors.cardLavender,
        'icon': Icons.business_center_rounded,
        'iconColor': AppColors.primaryPurple,
      },
      {
        'title': 'Yaz Trendi',
        'price': '₺890',
        'color': AppColors.cardYellow,
        'icon': Icons.wb_sunny_rounded,
        'iconColor': AppColors.accentGold,
      },
      {
        'title': 'Gece Şıklığı',
        'price': '₺3.100',
        'color': AppColors.cardBlue,
        'icon': Icons.nights_stay_rounded,
        'iconColor': AppColors.accentBlue,
      },
    ];

    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(left: 20),
        itemCount: combos.length,
        itemBuilder: (_, i) => ComboCard(
          title: combos[i]['title'] as String,
          price: combos[i]['price'] as String,
          cardColor: combos[i]['color'] as Color,
          outfitIcon: combos[i]['icon'] as IconData,
          iconColor: combos[i]['iconColor'] as Color,
          hasAiBadge: i < 2,
        ),
      ),
    );
  }

  Widget _buildInfluencers() {
    final influencers = [
      {
        'name': 'Ayşe K.',
        'tag': '@ayse.style',
        'color': AppColors.cardLavender,
        'avatarColor': AppColors.primaryPurple,
      },
      {
        'name': 'Melis T.',
        'tag': '@melis.mode',
        'color': AppColors.cardRose,
        'avatarColor': AppColors.primaryPink,
      },
      {
        'name': 'Selin A.',
        'tag': '@selin.chic',
        'color': AppColors.cardMint,
        'avatarColor': AppColors.accentMint,
      },
      {
        'name': 'Büşra Y.',
        'tag': '@busra.fit',
        'color': AppColors.cardPeach,
        'avatarColor': AppColors.accentCoral,
      },
    ];

    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(left: 20),
        itemCount: influencers.length,
        itemBuilder: (_, i) => InfluencerCard(
          name: influencers[i]['name'] as String,
          tag: influencers[i]['tag'] as String,
          cardColor: influencers[i]['color'] as Color,
          avatarColor: influencers[i]['avatarColor'] as Color,
        ),
      ),
    );
  }

  Widget _buildWardrobe() {
    final items = [
      {
        'icon': Icons.dry_cleaning_rounded,
        'label': 'Üstler',
        'count': '24',
        'color': AppColors.cardRose,
      },
      {
        'icon': Icons.accessibility_new_rounded,
        'label': 'Altlar',
        'count': '18',
        'color': AppColors.cardLavender,
      },
      {
        'icon': Icons.hiking_rounded,
        'label': 'Ayakkabı',
        'count': '12',
        'color': AppColors.cardPeach,
      },
      {
        'icon': Icons.watch_rounded,
        'label': 'Aksesuar',
        'count': '31',
        'color': AppColors.cardMint,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.85,
        ),
        itemCount: items.length,
        itemBuilder: (_, i) {
          return Container(
            decoration: BoxDecoration(
              color: items[i]['color'] as Color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  items[i]['icon'] as IconData,
                  size: 28,
                  color: AppColors.textPrimary,
                ),
                const SizedBox(height: 6),
                Text(
                  items[i]['label'] as String,
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  items[i]['count'] as String,
                  style: GoogleFonts.dmSans(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}