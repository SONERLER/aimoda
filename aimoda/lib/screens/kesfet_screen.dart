import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class KesfetScreen extends StatefulWidget {
  const KesfetScreen({super.key});

  @override
  State<KesfetScreen> createState() => _KesfetScreenState();
}

class _KesfetScreenState extends State<KesfetScreen> {
  int _selectedCategory = 0;

  final categories = [
    'Tümü',
    'Günlük',
    'Ofis',
    'Gece',
    'Spor',
    'Özel Gün',
  ];

  final List<Map<String, dynamic>> _stores = [
    {
      'name': 'Zara TR',
      'tag': '@zara.turkey',
      'color': const Color(0xFF1A1A1A),
      'bg': AppColors.cardLavender,
      'isSponsored': true,
      'followers': '2.4M',
    },
    {
      'name': 'Mango',
      'tag': '@mango.tr',
      'color': AppColors.primaryPink,
      'bg': AppColors.cardRose,
      'isSponsored': true,
      'followers': '1.8M',
    },
    {
      'name': 'LC Waikiki',
      'tag': '@lcwaikiki',
      'color': AppColors.accentBlue,
      'bg': AppColors.cardBlue,
      'isSponsored': false,
      'followers': '3.1M',
    },
    {
      'name': 'Koton',
      'tag': '@koton',
      'color': AppColors.accentMint,
      'bg': AppColors.cardMint,
      'isSponsored': true,
      'followers': '980K',
    },
  ];

  final List<Map<String, dynamic>> _posts = [
    {
      'store': 'Zara TR',
      'title': 'İlkbahar Koleksiyonu',
      'desc': 'Pastel tonlar bu sezon çok konuşulacak',
      'price': '₺899',
      'oldPrice': '₺1.299',
      'cardColor': AppColors.cardLavender,
      'iconColor': AppColors.primaryPurple,
      'icon': Icons.checkroom_rounded,
      'isSponsored': true,
      'likes': '4.2K',
      'saves': '891',
      'tag': 'Günlük',
    },
    {
      'store': 'Mango',
      'title': 'Ofis Şıklığı Seti',
      'desc': 'Blazer + pantolon kombinasyonu',
      'price': '₺2.150',
      'oldPrice': '',
      'cardColor': AppColors.cardRose,
      'iconColor': AppColors.primaryPink,
      'icon': Icons.business_center_rounded,
      'isSponsored': true,
      'likes': '3.7K',
      'saves': '654',
      'tag': 'Ofis',
    },
    {
      'store': 'Koton',
      'title': 'Yaz Elbise Serisi',
      'desc': 'Hafif kumaş, canlı renkler',
      'price': '₺649',
      'oldPrice': '₺899',
      'cardColor': AppColors.cardMint,
      'iconColor': AppColors.accentMint,
      'icon': Icons.dry_cleaning_rounded,
      'isSponsored': true,
      'likes': '2.9K',
      'saves': '412',
      'tag': 'Günlük',
    },
    {
      'store': 'LC Waikiki',
      'title': 'Spor Giyim Koleksiyonu',
      'desc': 'Rahat ve şık bir arada',
      'price': '₺449',
      'oldPrice': '',
      'cardColor': AppColors.cardBlue,
      'iconColor': AppColors.accentBlue,
      'icon': Icons.sports_gymnastics_rounded,
      'isSponsored': false,
      'likes': '1.8K',
      'saves': '234',
      'tag': 'Spor',
    },
    {
      'store': 'Zara TR',
      'title': 'Gece Şıklığı',
      'desc': 'Akşam davetleri için özel seçim',
      'price': '₺3.200',
      'oldPrice': '₺4.100',
      'cardColor': AppColors.cardYellow,
      'iconColor': AppColors.accentGold,
      'icon': Icons.nights_stay_rounded,
      'isSponsored': true,
      'likes': '5.1K',
      'saves': '1.2K',
      'tag': 'Gece',
    },
    {
      'store': 'Mango',
      'title': 'Özel Gün Kombini',
      'desc': 'Nişan, düğün davetleri için',
      'price': '₺4.500',
      'oldPrice': '',
      'cardColor': AppColors.cardPeach,
      'iconColor': AppColors.accentCoral,
      'icon': Icons.celebration_rounded,
      'isSponsored': true,
      'likes': '6.3K',
      'saves': '2.1K',
      'tag': 'Özel Gün',
    },
  ];

  List<Map<String, dynamic>> get _filteredPosts {
    if (_selectedCategory == 0) return _posts;
    final cat = categories[_selectedCategory];
    return _posts.where((p) => p['tag'] == cat).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildSearchBar()),
            SliverToBoxAdapter(child: _buildFeaturedBanner()),
            SliverToBoxAdapter(child: _buildStoreRow()),
            SliverToBoxAdapter(child: _buildCategoryFilter()),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => _PostCard(post: _filteredPosts[i]),
                  childCount: _filteredPosts.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── HEADER ──
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Keşfet',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                'Mağaza kombinlerini keşfet',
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
        ],
      ),
    );
  }

  // ── ARAMA ──
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            const Icon(Icons.search_rounded,
                color: AppColors.textSecondary, size: 20),
            const SizedBox(width: 10),
            Text(
              'Mağaza, kombin, stil ara...',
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

  // ── FEATURED BANNER ──
  Widget _buildFeaturedBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        height: 130,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1A1A2E), Color(0xFF9B5DE5)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryPurple.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Dekoratif daireler
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              right: 30,
              bottom: -30,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.accentGold.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '✦ ÖZEL KAMPANYA',
                            style: GoogleFonts.dmSans(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: AppColors.accentGold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Yaz Sezonu\n%40\'a Kadar İndirim',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: AppColors.primaryPink,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Hemen Keşfet',
                            style: GoogleFonts.dmSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.local_offer_rounded,
                    color: Colors.white,
                    size: 60,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── MAĞAZA SIRASI ──
  Widget _buildStoreRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
          child: Row(
            children: [
              const Icon(Icons.store_rounded,
                  size: 18, color: AppColors.primaryPink),
              const SizedBox(width: 8),
              Text(
                'Öne Çıkan Mağazalar',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                'Tümü',
                style: GoogleFonts.dmSans(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 20),
            itemCount: _stores.length,
            itemBuilder: (_, i) => _StoreChip(store: _stores[i]),
          ),
        ),
      ],
    );
  }

  // ── KATEGORİ FİLTRE ──
  Widget _buildCategoryFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
          child: Row(
            children: [
              const Icon(Icons.grid_view_rounded,
                  size: 18, color: AppColors.primaryPurple),
              const SizedBox(width: 8),
              Text(
                'Kombine Göz At',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 42,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(left: 20),
            itemCount: categories.length,
            itemBuilder: (_, i) {
              final isSelected = _selectedCategory == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? const LinearGradient(
                            colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                          )
                        : null,
                    color: isSelected ? null : Colors.white,
                    borderRadius: BorderRadius.circular(21),
                    border: Border.all(
                      color: isSelected
                          ? Colors.transparent
                          : AppColors.textLight.withOpacity(0.3),
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primaryPink.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      categories[i],
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color:
                            isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ── MAĞAZA CHİP ──
class _StoreChip extends StatelessWidget {
  final Map<String, dynamic> store;
  const _StoreChip({required this.store});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 14),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: store['bg'] as Color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.store_rounded,
                    color: store['color'] as Color,
                    size: 26,
                  ),
                ),
              ),
              if (store['isSponsored'] as bool)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: const Icon(
                      Icons.verified_rounded,
                      color: Colors.white,
                      size: 10,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            store['name'] as String,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            store['followers'] as String,
            style: GoogleFonts.dmSans(
              fontSize: 10,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }
}

// ── POST KARTI ──
class _PostCard extends StatefulWidget {
  final Map<String, dynamic> post;
  const _PostCard({required this.post});

  @override
  State<_PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<_PostCard> {
  bool _isSaved = false;
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return Container(
      decoration: BoxDecoration(
        color: post['cardColor'] as Color,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Görsel alan
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(18)),
                  child: Container(
                    width: double.infinity,
                    color: (post['cardColor'] as Color).withOpacity(0.7),
                    child: Center(
                      child: Icon(
                        post['icon'] as IconData,
                        size: 70,
                        color: (post['iconColor'] as Color).withOpacity(0.6),
                      ),
                    ),
                  ),
                ),

                // Sponsored rozeti
                if (post['isSponsored'] as bool)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'REKLAM',
                        style: GoogleFonts.dmSans(
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),

                // Kaydet butonu
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => setState(() => _isSaved = !_isSaved),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Icon(
                        _isSaved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        size: 16,
                        color: _isSaved
                            ? AppColors.primaryPink
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),

                // AI Dene butonu
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryPink.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.auto_awesome,
                              color: Colors.white, size: 10),
                          const SizedBox(width: 3),
                          Text(
                            'AI Dene',
                            style: GoogleFonts.dmSans(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bilgi alanı
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mağaza adı
                Row(
                  children: [
                    const Icon(Icons.store_rounded,
                        size: 11, color: AppColors.textLight),
                    const SizedBox(width: 3),
                    Text(
                      post['store'] as String,
                      style: GoogleFonts.dmSans(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  post['title'] as String,
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  post['desc'] as String,
                  style: GoogleFonts.dmSans(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                // Fiyat
                Row(
                  children: [
                    Text(
                      post['price'] as String,
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryPink,
                      ),
                    ),
                    if ((post['oldPrice'] as String).isNotEmpty) ...[
                      const SizedBox(width: 5),
                      Text(
                        post['oldPrice'] as String,
                        style: GoogleFonts.dmSans(
                          fontSize: 10,
                          color: AppColors.textLight,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                    const Spacer(),
                    GestureDetector(
                      onTap: () => setState(() => _isLiked = !_isLiked),
                      child: Icon(
                        _isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 16,
                        color: _isLiked
                            ? AppColors.primaryPink
                            : AppColors.textLight,
                      ),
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