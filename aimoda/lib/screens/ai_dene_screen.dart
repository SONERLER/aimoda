import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class AiDeneScreen extends StatefulWidget {
  const AiDeneScreen({super.key});

  @override
  State<AiDeneScreen> createState() => _AiDeneScreenState();
}

class _AiDeneScreenState extends State<AiDeneScreen> {
  bool _photoUploaded = false;
  bool _outfitUploaded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context)),
          SliverToBoxAdapter(child: _buildStepIndicator()),
          SliverToBoxAdapter(child: _buildPhotoSection()),
          SliverToBoxAdapter(child: _buildArrow()),
          SliverToBoxAdapter(child: _buildOutfitSection()),
          SliverToBoxAdapter(child: _buildTips()),
          SliverToBoxAdapter(child: _buildGenerateButton()),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }

  // ── HEADER ──
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.auto_awesome, color: Colors.white, size: 14),
                    const SizedBox(width: 6),
                    Text(
                      'AI Destekli',
                      style: GoogleFonts.dmSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Kıyafeti Dene',
            style: GoogleFonts.playfairDisplay(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Fotoğrafını yükle, kıyafeti seç\nAI geriye kalanını yapsın ✨',
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: Colors.white.withOpacity(0.85),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // ── ADIM GÖSTERGESİ ──
  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Row(
        children: [
          _StepBadge(
            number: '1',
            label: 'Fotoğrafını Yükle',
            isActive: true,
            isDone: _photoUploaded,
          ),
          Expanded(
            child: Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _photoUploaded
                      ? [AppColors.primaryPurple, AppColors.primaryPink]
                      : [AppColors.textLight, AppColors.textLight],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          _StepBadge(
            number: '2',
            label: 'Kombini Seç',
            isActive: _photoUploaded,
            isDone: _outfitUploaded,
          ),
          Expanded(
            child: Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _outfitUploaded
                      ? [AppColors.primaryPurple, AppColors.primaryPink]
                      : [AppColors.textLight, AppColors.textLight],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          _StepBadge(
            number: '3',
            label: 'Oluştur',
            isActive: _outfitUploaded,
            isDone: false,
          ),
        ],
      ),
    );
  }

  // ── FOTOĞRAF YÜKLEME ──
  Widget _buildPhotoSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text(
                    '1',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Kendi Fotoğrafını Yükle',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 38),
            child: Text(
              'Tam boy, düz arka planlı fotoğraf en iyi sonucu verir',
              style: GoogleFonts.dmSans(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => setState(() => _photoUploaded = !_photoUploaded),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: _photoUploaded
                    ? AppColors.cardLavender
                    : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _photoUploaded
                      ? AppColors.primaryPurple
                      : AppColors.textLight.withOpacity(0.3),
                  width: _photoUploaded ? 2 : 1.5,
                  style: _photoUploaded
                      ? BorderStyle.solid
                      : BorderStyle.solid,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _photoUploaded
                        ? AppColors.primaryPurple.withOpacity(0.12)
                        : Colors.black.withOpacity(0.04),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _photoUploaded
                  ? _buildUploadedPhoto()
                  : _buildUploadPrompt(
                      icon: Icons.person_rounded,
                      title: 'Fotoğraf Yükle',
                      subtitle: 'Tam boy fotoğrafın olsun',
                      color: AppColors.primaryPurple,
                    ),
            ),
          ),
          if (!_photoUploaded) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _QuickTip(icon: Icons.straighten_rounded, text: 'Tam boy')),
                const SizedBox(width: 8),
                Expanded(child: _QuickTip(icon: Icons.wb_sunny_rounded, text: 'İyi ışık')),
                const SizedBox(width: 8),
                Expanded(child: _QuickTip(icon: Icons.crop_free_rounded, text: 'Düz zemin')),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildUploadedPhoto() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Container(
            color: AppColors.cardLavender,
            child: Center(
              child: Icon(
                Icons.person_rounded,
                size: 100,
                color: AppColors.primaryPurple.withOpacity(0.4),
              ),
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: GestureDetector(
            onTap: () => setState(() => _photoUploaded = false),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primaryPink,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryPink.withOpacity(0.3),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: const Icon(Icons.close_rounded, color: Colors.white, size: 16),
            ),
          ),
        ),
        Positioned(
          bottom: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.primaryPurple,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_rounded, color: Colors.white, size: 13),
                const SizedBox(width: 4),
                Text(
                  'Fotoğraf Yüklendi',
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── OK ──
  Widget _buildArrow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryPink.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            Icons.add_rounded,
            color: Colors.white,
            size: 22,
          ),
        ),
      ),
    );
  }

  // ── KOMBİN YÜKLEME ──
  Widget _buildOutfitSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _photoUploaded
                        ? [const Color(0xFF9B5DE5), const Color(0xFFE8446A)]
                        : [AppColors.textLight, AppColors.textLight],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text(
                    '2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Kombinini Seç',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: _photoUploaded
                      ? AppColors.textPrimary
                      : AppColors.textLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 38),
            child: Text(
              'Dolabından seç veya yeni bir fotoğraf yükle',
              style: GoogleFonts.dmSans(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Kaynak seçimi
          Row(
            children: [
              Expanded(
                child: _SourceButton(
                  icon: Icons.photo_library_rounded,
                  label: 'Dolabımdan',
                  color: AppColors.primaryPurple,
                  bgColor: AppColors.cardLavender,
                  isEnabled: _photoUploaded,
                  onTap: () => setState(() => _outfitUploaded = true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SourceButton(
                  icon: Icons.add_photo_alternate_rounded,
                  label: 'Fotoğraf Yükle',
                  color: AppColors.primaryPink,
                  bgColor: AppColors.cardRose,
                  isEnabled: _photoUploaded,
                  onTap: () => setState(() => _outfitUploaded = true),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Kombin önizleme alanı
          GestureDetector(
            onTap: _photoUploaded
                ? () => setState(() => _outfitUploaded = !_outfitUploaded)
                : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: _outfitUploaded
                    ? AppColors.cardRose
                    : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _outfitUploaded
                      ? AppColors.primaryPink
                      : _photoUploaded
                          ? AppColors.textLight.withOpacity(0.3)
                          : AppColors.textLight.withOpacity(0.15),
                  width: _outfitUploaded ? 2 : 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _outfitUploaded
                        ? AppColors.primaryPink.withOpacity(0.12)
                        : Colors.black.withOpacity(0.04),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _outfitUploaded
                  ? _buildUploadedOutfit()
                  : _buildUploadPrompt(
                      icon: Icons.checkroom_rounded,
                      title: _photoUploaded
                          ? 'Kombin Seç'
                          : 'Önce fotoğrafını yükle',
                      subtitle: _photoUploaded
                          ? 'Yukarıdan bir yöntem seç'
                          : '1. adımı tamamla',
                      color: _photoUploaded
                          ? AppColors.primaryPink
                          : AppColors.textLight,
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadedOutfit() {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Container(
            color: AppColors.cardRose,
            child: Center(
              child: Icon(
                Icons.checkroom_rounded,
                size: 90,
                color: AppColors.primaryPink.withOpacity(0.4),
              ),
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: GestureDetector(
            onTap: () => setState(() => _outfitUploaded = false),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primaryPink,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close_rounded, color: Colors.white, size: 16),
            ),
          ),
        ),
        Positioned(
          bottom: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.primaryPink,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_rounded, color: Colors.white, size: 13),
                const SizedBox(width: 4),
                Text(
                  'Kombin Seçildi',
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUploadPrompt({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 32),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: GoogleFonts.dmSans(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: GoogleFonts.dmSans(
            fontSize: 12,
            color: AppColors.textLight,
          ),
        ),
      ],
    );
  }

  // ── İPUÇLARI ──
  Widget _buildTips() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardYellow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.accentGold.withOpacity(0.3),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.lightbulb_rounded,
              color: AppColors.accentGold,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'En iyi sonuç için',
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Düz duruş, iyi ışık ve beyaz/düz arka plan olan fotoğraflar çok daha başarılı sonuç verir.',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── OLUŞTUR BUTONU ──
  Widget _buildGenerateButton() {
    final isReady = _photoUploaded && _outfitUploaded;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: GestureDetector(
        onTap: isReady ? () => _showResultSheet() : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          height: 58,
          decoration: BoxDecoration(
            gradient: isReady
                ? const LinearGradient(
                    colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : null,
            color: isReady ? null : AppColors.textLight.withOpacity(0.2),
            borderRadius: BorderRadius.circular(18),
            boxShadow: isReady
                ? [
                    BoxShadow(
                      color: AppColors.primaryPink.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.auto_awesome,
                color: isReady ? Colors.white : AppColors.textLight,
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                isReady ? 'AI ile Oluştur!' : 'Adımları tamamla',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isReady ? Colors.white : AppColors.textLight,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── SONUÇ BOTTOM SHEET ──
  void _showResultSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textLight.withOpacity(0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            // Yükleniyor animasyonu
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryPink.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Colors.white,
                size: 38,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'AI Çalışıyor...',
              style: GoogleFonts.playfairDisplay(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Kıyafet senin üzerine uygulanıyor ✨',
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: 0.7,
                  minHeight: 8,
                  backgroundColor: AppColors.background,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryPink),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_rounded, color: AppColors.primaryPurple, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Gerçek uygulamada burada AI görsel sonucu görünecek',
                        style: GoogleFonts.dmSans(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── YARDIMCI WİDGET'LAR ──

class _StepBadge extends StatelessWidget {
  final String number;
  final String label;
  final bool isActive;
  final bool isDone;

  const _StepBadge({
    required this.number,
    required this.label,
    required this.isActive,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            gradient: isActive || isDone
                ? const LinearGradient(
                    colors: [Color(0xFF9B5DE5), Color(0xFFE8446A)],
                  )
                : null,
            color: isActive || isDone ? null : AppColors.textLight.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
                : Text(
                    number,
                    style: TextStyle(
                      color: isActive ? Colors.white : AppColors.textLight,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: isActive ? AppColors.textPrimary : AppColors.textLight,
          ),
        ),
      ],
    );
  }
}

class _QuickTip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _QuickTip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.textLight.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 13, color: AppColors.primaryPurple),
          const SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _SourceButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color bgColor;
  final bool isEnabled;
  final VoidCallback onTap;

  const _SourceButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.bgColor,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: isEnabled ? 1.0 : 0.4,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: color.withOpacity(0.2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}