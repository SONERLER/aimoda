import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class GardiropScreen extends StatefulWidget {
  const GardiropScreen({super.key});

  @override
  State<GardiropScreen> createState() => _GardiropScreenState();
}

class _GardiropScreenState extends State<GardiropScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _DolapTab(),
                  _KaydedilenlerTab(),
                  _KendiKombinlerimTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gardırobum',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '85 parça · 12 kombin',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.cardRose,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.tune_rounded,
              color: AppColors.primaryPink,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.cardLavender,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.search_rounded,
              color: AppColors.primaryPurple,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.cardLavender.withOpacity(0.5),
          borderRadius: BorderRadius.circular(14),
        ),
        child: TabBar(
          controller: _tabController,
          indicator: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryPink.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelStyle: GoogleFonts.dmSans(
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelStyle: GoogleFonts.dmSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          labelColor: Colors.white,
          unselectedLabelColor: AppColors.textSecondary,
          tabs: const [
            Tab(text: 'Dolabım'),
            Tab(text: 'Kaydettiklerim'),
            Tab(text: 'Kombinlerim'),
          ],
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPink.withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add_rounded, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Kıyafet Ekle',
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// TAB 1: DOLABIM
// ─────────────────────────────────────────
class _DolapTab extends StatelessWidget {
  final categories = const [
    {'label': 'Tümü', 'count': '85'},
    {'label': 'Üstler', 'count': '24'},
    {'label': 'Altlar', 'count': '18'},
    {'label': 'Elbise', 'count': '11'},
    {'label': 'Ayakkabı', 'count': '12'},
    {'label': 'Çanta', 'count': '8'},
    {'label': 'Aksesuar', 'count': '12'},
  ];

  final items = const [
    {'label': 'Kırmızı Elbise', 'category': 'Elbise', 'color': 0xFFFDE8E8, 'iconColor': 0xFFE8446A},
    {'label': 'Beyaz Gömlek', 'category': 'Üstler', 'color': 0xFFEDE4F5, 'iconColor': 0xFF9B5DE5},
    {'label': 'Mom Jean', 'category': 'Altlar', 'color': 0xFFDDEEFF, 'iconColor': 0xFF4CC9F0},
    {'label': 'Trençkot', 'category': 'Üstler', 'color': 0xFFFFEDD8, 'iconColor': 0xFFFF6B6B},
    {'label': 'Topuklu Bot', 'category': 'Ayakkabı', 'color': 0xFFE0F5EE, 'iconColor': 0xFF06D6A0},
    {'label': 'Mini Çanta', 'category': 'Çanta', 'color': 0xFFFFF5CC, 'iconColor': 0xFFFFBE0B},
  ];

  const _DolapTab();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Kategori filtresi
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            itemCount: categories.length,
            itemBuilder: (_, i) {
              final isSelected = i == 0;
              return GestureDetector(
                onTap: () {},
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? const LinearGradient(
                            colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                          )
                        : null,
                    color: isSelected ? null : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? Colors.transparent
                          : AppColors.textLight.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        categories[i]['label']!,
                        style: GoogleFonts.dmSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        categories[i]['count']!,
                        style: GoogleFonts.dmSans(
                          fontSize: 11,
                          color: isSelected
                              ? Colors.white.withOpacity(0.8)
                              : AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        // Grid
        Expanded(
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemCount: items.length,
            itemBuilder: (_, i) => _ClothingCard(item: items[i]),
          ),
        ),
      ],
    );
  }
}

class _ClothingCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _ClothingCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(item['color'] as int),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(
                Icons.checkroom_rounded,
                size: 70,
                color: Color(item['iconColor'] as int),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['label'] as String,
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item['category'] as String,
                        style: GoogleFonts.dmSans(
                          fontSize: 10,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.favorite_border_rounded,
                      size: 16,
                      color: AppColors.primaryPink,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// TAB 2: KAYDETTİKLERİM
// ─────────────────────────────────────────
class _KaydedilenlerTab extends StatelessWidget {
  const _KaydedilenlerTab();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Başkalarından kaydettiklerim
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _SectionTitle(
              title: 'Başkalarından Beğendiklerim',
              subtitle: '14 kombin',
              icon: Icons.favorite_rounded,
              iconColor: AppColors.primaryPink,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
              itemCount: 4,
              itemBuilder: (_, i) => _SavedComboCard(
                name: ['@ayse.style', '@melis.mode', '@selin.chic', '@busra.fit'][i],
                label: ['Boho Şık', 'Ofis Trendi', 'Yaz Kombini', 'Gece Stili'][i],
                cardColor: [
                  AppColors.cardRose,
                  AppColors.cardLavender,
                  AppColors.cardMint,
                  AppColors.cardPeach,
                ][i],
                iconColor: [
                  AppColors.primaryPink,
                  AppColors.primaryPurple,
                  AppColors.accentMint,
                  AppColors.accentCoral,
                ][i],
              ),
            ),
          ),
        ),

        // Kendi beğendiklerim
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          sliver: SliverToBoxAdapter(
            child: _SectionTitle(
              title: 'Kendi Kombinlerimden Favoriler',
              subtitle: '8 kombin',
              icon: Icons.star_rounded,
              iconColor: AppColors.accentGold,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (_, i) => _FavoriteCard(
                label: ['Yazlık Set', 'Klasik Şık', 'Spor Chic', 'Akşam Üstü'][i % 4],
                cardColor: [
                  AppColors.cardYellow,
                  AppColors.cardBlue,
                  AppColors.cardRose,
                  AppColors.cardLavender,
                ][i % 4],
                iconColor: [
                  AppColors.accentGold,
                  AppColors.accentBlue,
                  AppColors.primaryPink,
                  AppColors.primaryPurple,
                ][i % 4],
              ),
              childCount: 4,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
          ),
        ),
      ],
    );
  }
}

class _SavedComboCard extends StatelessWidget {
  final String name;
  final String label;
  final Color cardColor;
  final Color iconColor;

  const _SavedComboCard({
    required this.name,
    required this.label,
    required this.cardColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(Icons.checkroom_rounded, size: 65, color: iconColor),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.person_rounded, size: 12, color: AppColors.textSecondary),
                    const SizedBox(width: 3),
                    Text(
                      name,
                      style: GoogleFonts.dmSans(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.bookmark_rounded, size: 14, color: AppColors.primaryPink),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  final String label;
  final Color cardColor;
  final Color iconColor;

  const _FavoriteCard({
    required this.label,
    required this.cardColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Center(
                  child: Icon(Icons.style_rounded, size: 60, color: iconColor),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Icon(Icons.star_rounded, size: 18, color: AppColors.accentGold),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Text(
              label,
              style: GoogleFonts.dmSans(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// TAB 3: KOMBİNLERİM
// ─────────────────────────────────────────
class _KendiKombinlerimTab extends StatelessWidget {
  const _KendiKombinlerimTab();

  final items = const [
    {'label': 'Bahar Kombini', 'date': '2 gün önce', 'color': 0xFFFDE8E8, 'iconColor': 0xFFE8446A},
    {'label': 'İş Toplantısı', 'date': '5 gün önce', 'color': 0xFFEDE4F5, 'iconColor': 0xFF9B5DE5},
    {'label': 'Hafta Sonu', 'date': '1 hafta önce', 'color': 0xFFE0F5EE, 'iconColor': 0xFF06D6A0},
    {'label': 'Akşam Yemeği', 'date': '2 hafta önce', 'color': 0xFFFFEDD8, 'iconColor': 0xFFFF6B6B},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        return Container(
          decoration: BoxDecoration(
            color: Color(item['color'] as int),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: Icon(
                    Icons.style_rounded,
                    size: 65,
                    color: Color(item['iconColor'] as int),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['label'] as String,
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.access_time_rounded, size: 11, color: AppColors.textLight),
                        const SizedBox(width: 3),
                        Text(
                          item['date'] as String,
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            color: AppColors.textLight,
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.more_horiz_rounded, size: 16, color: AppColors.textSecondary),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────
// YARDIMCI WIDGET
// ─────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  const _SectionTitle({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: iconColor),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.playfairDisplay(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        Text(
          subtitle,
          style: GoogleFonts.dmSans(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}