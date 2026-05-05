import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/common_widgets.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  bool _showAll = false;

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final projects = PortfolioData.projects;
    final featuredProjects = projects.where((p) => p.featured).toList();
    final otherProjects = projects.where((p) => !p.featured).toList();

    // Grid columns: 1 mobile, 2 tablet, 3 desktop
    final gridCols = r.val(mobile: 1, tablet: 2, desktop: 3);

    return Container(
      color: AppColors.surface.withOpacity(0.4),
      padding: EdgeInsets.symmetric(horizontal: r.hPad, vertical: r.vPad),
      child: Column(
        children: [
          const SectionLabel(label: 'Projects'),
          const SizedBox(height: 12),
          Text("Things I've built",
              style: GoogleFonts.inter(fontSize: 15, color: AppColors.textMuted)),
          SizedBox(height: r.val(mobile: 40, tablet: 48, desktop: 60)),

          // Featured projects
          ...featuredProjects.asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: _FeaturedProjectCard(project: e.value, index: e.key),
              )),

          SizedBox(height: r.val(mobile: 24, tablet: 32, desktop: 40)),

          // Other projects
          if (otherProjects.isNotEmpty) ...[
            Text('Other noteworthy projects',
                style: GoogleFonts.poppins(
                    fontSize: r.val(mobile: 16, tablet: 17, desktop: 18),
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 28),
            // Use LayoutBuilder so we get the exact available width for cards
            LayoutBuilder(builder: (context, constraints) {
              final availW = constraints.maxWidth;
              final spacing = 20.0;
              final cols = gridCols;
              // Item height: derive from width so cards are proportional
              final itemW = (availW - spacing * (cols - 1)) / cols;
              final itemH = (itemW * 1.05).clamp(200.0, 340.0);

              final displayCount = _showAll
                  ? otherProjects.length
                  : otherProjects.length.clamp(0, cols == 1 ? 3 : cols * 2);

              return Column(children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: spacing,
                    crossAxisSpacing: spacing,
                    mainAxisExtent: itemH,
                  ),
                  itemCount: displayCount,
                  itemBuilder: (_, i) => _OtherProjectCard(project: otherProjects[i]),
                ),
                if (otherProjects.length > displayCount || _showAll) ...[
                  const SizedBox(height: 36),
                  GlowButton(
                    label: _showAll ? 'Show Less' : 'Show More',
                    onTap: () => setState(() => _showAll = !_showAll),
                    outlined: true,
                    icon: _showAll
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                  ),
                ],
              ]);
            }),
          ],
        ],
      ),
    );
  }
}

class _FeaturedProjectCard extends StatefulWidget {
  final Project project;
  final int index;
  const _FeaturedProjectCard({required this.project, required this.index});

  @override
  State<_FeaturedProjectCard> createState() => _FeaturedProjectCardState();
}

class _FeaturedProjectCardState extends State<_FeaturedProjectCard> {
  bool _hovering = false;

  Future<void> _launch(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final p = widget.project;
    final isEven = widget.index % 2 == 0;
    final accentColor = Color(p.gradient[0]);

    // Image panel — height scales with viewport width
    final imageH = r.val(mobile: 200.0, tablet: 240.0, desktop: 280.0);

    final imageWidget = MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: imageH,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [accentColor.withOpacity(0.3), Color(p.gradient[1]).withOpacity(0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: _hovering ? accentColor.withOpacity(0.6) : AppColors.border),
          boxShadow: _hovering
              ? [BoxShadow(color: accentColor.withOpacity(0.2), blurRadius: 30)]
              : [],
        ),
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              width: 60, height: 60,
              decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.2), shape: BoxShape.circle),
              child: Icon(Icons.phone_iphone_rounded, color: accentColor, size: 28),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                p.title.split('–')[0].trim(),
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
            ),
          ]),
        ),
      ),
    );

    final textWidget = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: accentColor.withOpacity(0.15), borderRadius: BorderRadius.circular(4)),
          child: Text('Featured Project',
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 11, color: accentColor, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: 14),
        Text(p.title,
            style: GoogleFonts.poppins(
                fontSize: r.cardTitleFont, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(p.description,
              style: GoogleFonts.inter(
                  fontSize: r.bodyFont, color: AppColors.textSecondary, height: 1.8)),
        ),
        const SizedBox(height: 16),
        Wrap(spacing: 8, runSpacing: 8,
            children: p.tech.map((t) => TechChip(label: t, color: accentColor)).toList()),
        const SizedBox(height: 16),
        Row(children: [
          if (p.githubUrl.isNotEmpty)
            _IconLink(icon: FontAwesomeIcons.github, onTap: () => _launch(p.githubUrl), isFa: true),
          if (p.liveUrl.isNotEmpty) ...[
            const SizedBox(width: 12),
            _IconLink(icon: Icons.open_in_new_rounded, onTap: () => _launch(p.liveUrl)),
          ],
        ]),
      ],
    );

    // Stack vertically on mobile
    if (r.isMobile) {
      return FadeInWidget(
        delay: Duration(milliseconds: widget.index * 150),
        child: Column(children: [
          imageWidget,
          const SizedBox(height: 20),
          textWidget,
        ]),
      );
    }

    final gapW = r.isTablet ? 28.0 : 40.0;
    return FadeInWidget(
      delay: Duration(milliseconds: widget.index * 150),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: isEven
              ? [Expanded(flex: 5, child: imageWidget), SizedBox(width: gapW), Expanded(flex: 5, child: textWidget)]
              : [Expanded(flex: 5, child: textWidget), SizedBox(width: gapW), Expanded(flex: 5, child: imageWidget)],
        ),
      ),
    );
  }
}

class _OtherProjectCard extends StatefulWidget {
  final Project project;
  const _OtherProjectCard({required this.project});

  @override
  State<_OtherProjectCard> createState() => _OtherProjectCardState();
}

class _OtherProjectCardState extends State<_OtherProjectCard> {
  bool _hovering = false;

  Future<void> _launch(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final p = widget.project;
    final accentColor = Color(p.gradient[0]);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(r.val(mobile: 18.0, tablet: 20.0, desktop: 24.0)),
        decoration: BoxDecoration(
          color: _hovering ? AppColors.cardHover : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovering ? accentColor.withOpacity(0.5) : AppColors.border),
          boxShadow: _hovering
              ? [BoxShadow(color: accentColor.withOpacity(0.1), blurRadius: 25)]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Icon(Icons.folder_outlined, color: accentColor, size: 30),
              Row(children: [
                if (p.githubUrl.isNotEmpty)
                  _IconLink(icon: FontAwesomeIcons.github, onTap: () => _launch(p.githubUrl), isFa: true, size: 15),
                if (p.liveUrl.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  _IconLink(icon: Icons.open_in_new_rounded, onTap: () => _launch(p.liveUrl), size: 15),
                ],
              ]),
            ]),
            const SizedBox(height: 14),
            Text(p.title,
                style: GoogleFonts.poppins(
                    fontSize: r.val(mobile: 14, tablet: 15, desktop: 16),
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Expanded(
              child: Text(p.description,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                      fontSize: 13, color: AppColors.textSecondary, height: 1.7)),
            ),
            const SizedBox(height: 12),
            Wrap(spacing: 6, runSpacing: 6,
                children: p.tech.take(3)
                    .map((t) => TechChip(label: t, color: accentColor))
                    .toList()),
          ],
        ),
      ),
    );
  }
}

class _IconLink extends StatefulWidget {
  final dynamic icon;
  final VoidCallback onTap;
  final bool isFa;
  final double size;
  const _IconLink({required this.icon, required this.onTap, this.isFa = false, this.size = 18});

  @override
  State<_IconLink> createState() => _IconLinkState();
}

class _IconLinkState extends State<_IconLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: widget.isFa
              ? FaIcon(widget.icon as FaIconData, size: widget.size,
                  color: _hovering ? AppColors.accent : AppColors.textSecondary)
              : Icon(widget.icon as IconData, size: widget.size,
                  color: _hovering ? AppColors.accent : AppColors.textSecondary),
        ),
      ),
    );
  }
}
