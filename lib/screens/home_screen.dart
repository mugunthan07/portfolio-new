import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/nav_bar.dart';
import '../sections/hero_section.dart';
import '../sections/about_section.dart';
import '../sections/skills_section.dart';
import '../sections/experience_section.dart';
import '../sections/projects_section.dart';
import '../sections/contact_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(5, (_) => GlobalKey());
  bool _showScrollTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final show = _scrollController.offset > 400;
      if (show != _showScrollTop) setState(() => _showScrollTop = show);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(int index) {
    final ctx = _sectionKeys[index].currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 700), curve: Curves.easeInOut);
    }
  }

  // index 3 = ProjectsSection
  void _scrollToProjects() => _scrollToSection(3);

  Future<void> _downloadResume() async {
    const assetPath = 'assets/mugunthan_resume.pdf';
    const fileName = 'mugunthan_resume.pdf';

    if (kIsWeb) {
      // Web: asset is served statically — resolve against current base URL
      final uri = Uri.base.resolve(assetPath);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
      return;
    }

    // Mobile & Desktop: extract asset → temp file → open with native viewer
    try {
      final data = await rootBundle.load(assetPath);
      final bytes = data.buffer.asUint8List();

      // getApplicationSupportDirectory is guaranteed to exist on all platforms
      // (macOS sandbox creates it automatically, unlike Caches subdirs)
      final dir = Platform.isAndroid
          ? await getTemporaryDirectory()
          : await getApplicationSupportDirectory();

      await dir.create(recursive: true);
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(bytes, flush: true);
      // open_file uses FileProvider on Android and NSWorkspace on macOS
      final result = await OpenFile.open(file.path);
      debugPrint('OpenFile result: ${result.message}');
    } catch (e) {
      debugPrint('Resume open error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(children: [
              HeroSection(
                onViewWork: _scrollToProjects,
                onDownloadResume: _downloadResume,
              ),
              KeyedSubtree(key: _sectionKeys[0], child: const AboutSection()),
              KeyedSubtree(key: _sectionKeys[1], child: const SkillsSection()),
              KeyedSubtree(key: _sectionKeys[2], child: const ExperienceSection()),
              KeyedSubtree(key: _sectionKeys[3], child: const ProjectsSection()),
              KeyedSubtree(key: _sectionKeys[4], child: const ContactSection()),
              _Footer(),
            ]),
          ),
          Positioned(
            top: 0, left: 0, right: 0,
            child: NavBar(
              scrollController: _scrollController,
              sectionKeys: _sectionKeys,
            ),
          ),
          if (_showScrollTop)
            Positioned(
              bottom: 24, right: 20,
              child: _ScrollToTopButton(onTap: () => _scrollController.animateTo(
                  0, duration: const Duration(milliseconds: 800), curve: Curves.easeInOut)),
            ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: r.hPad,
          vertical: r.val(mobile: 28, tablet: 32, desktop: 40)),
      decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border))),
      child: r.isMobile
          ? Column(children: [
              ShaderMask(
                shaderCallback: (b) => AppColors.accentGradient.createShader(b),
                child: Text('${PortfolioData.name} ©️ ${DateTime.now().year}',
                    style: GoogleFonts.inter(
                        fontSize: 13, color: Colors.white, fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 8),
              Text('Built with Flutter 💙',
                  style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted)),
            ])
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ShaderMask(
                  shaderCallback: (b) => AppColors.accentGradient.createShader(b),
                  child: Text('${PortfolioData.name} ©️ ${DateTime.now().year}',
                      style: GoogleFonts.inter(
                          fontSize: 13, color: Colors.white, fontWeight: FontWeight.w500)),
                ),
                Text('Built with Flutter 💙',
                    style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted)),
              ],
            ),
    );
  }
}

class _ScrollToTopButton extends StatefulWidget {
  final VoidCallback onTap;
  const _ScrollToTopButton({required this.onTap});

  @override
  State<_ScrollToTopButton> createState() => _ScrollToTopButtonState();
}

class _ScrollToTopButtonState extends State<_ScrollToTopButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 44, height: 44,
          decoration: BoxDecoration(
            gradient: AppColors.accentGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withValues(alpha: _hovering ? 0.5 : 0.25),
                blurRadius: _hovering ? 25 : 15,
              )
            ],
          ),
          child: const Icon(Icons.keyboard_arrow_up_rounded, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}
