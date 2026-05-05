import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/common_widgets.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    final experiences = PortfolioData.experiences;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.hPad, vertical: r.vPad),
      child: Column(
        children: [
          const SectionLabel(label: 'Experience'),
          const SizedBox(height: 12),
          Text("Where I've worked",
              style: GoogleFonts.inter(fontSize: 15, color: AppColors.textMuted)),
          SizedBox(height: r.val(mobile: 40, tablet: 48, desktop: 60)),
          r.isMobile
              ? Column(children: [
                  _CompanyTabs(
                    experiences: experiences,
                    selectedIndex: _selectedIndex,
                    onSelect: (i) => setState(() => _selectedIndex = i),
                    isHorizontal: true,
                  ),
                  const SizedBox(height: 28),
                  _ExperienceDetail(experience: experiences[_selectedIndex]),
                ])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tab panel: proportional fraction of width, clamped
                    SizedBox(
                      width: (r.width * 0.22).clamp(160, 220),
                      child: _CompanyTabs(
                        experiences: experiences,
                        selectedIndex: _selectedIndex,
                        onSelect: (i) => setState(() => _selectedIndex = i),
                        isHorizontal: false,
                      ),
                    ),
                    SizedBox(width: r.isTablet ? 32 : 48),
                    Expanded(
                      child: _ExperienceDetail(experience: experiences[_selectedIndex]),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class _CompanyTabs extends StatelessWidget {
  final List<Experience> experiences;
  final int selectedIndex;
  final Function(int) onSelect;
  final bool isHorizontal;

  const _CompanyTabs({
    required this.experiences,
    required this.selectedIndex,
    required this.onSelect,
    required this.isHorizontal,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = List.generate(
      experiences.length,
      (i) => _CompanyTab(
        company: experiences[i].company,
        isSelected: selectedIndex == i,
        onTap: () => onSelect(i),
        isHorizontal: isHorizontal,
      ),
    );

    return isHorizontal
        ? SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: tabs),
          )
        : Column(crossAxisAlignment: CrossAxisAlignment.start, children: tabs);
  }
}

class _CompanyTab extends StatefulWidget {
  final String company;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isHorizontal;

  const _CompanyTab({
    required this.company,
    required this.isSelected,
    required this.onTap,
    required this.isHorizontal,
  });

  @override
  State<_CompanyTab> createState() => _CompanyTabState();
}

class _CompanyTabState extends State<_CompanyTab> {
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
          margin: widget.isHorizontal
              ? const EdgeInsets.only(right: 8)
              : const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? AppColors.accent.withOpacity(0.1)
                : _hovering
                    ? AppColors.card
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: widget.isHorizontal
                ? Border(bottom: BorderSide(
                    color: widget.isSelected ? AppColors.accent : Colors.transparent,
                    width: 2))
                : Border(left: BorderSide(
                    color: widget.isSelected
                        ? AppColors.accent
                        : _hovering ? AppColors.border : Colors.transparent,
                    width: 2)),
          ),
          child: Text(
            widget.company,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: widget.isSelected ? FontWeight.w600 : FontWeight.w400,
              color: widget.isSelected || _hovering
                  ? AppColors.accent
                  : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ExperienceDetail extends StatelessWidget {
  final Experience experience;
  const _ExperienceDetail({required this.experience});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    return FadeInWidget(
      key: ValueKey(experience.role),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            experience.role,
            style: GoogleFonts.poppins(
              fontSize: r.cardTitleFont,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          ShaderMask(
            shaderCallback: (b) => AppColors.accentGradient.createShader(b),
            child: Text('@ ${experience.company}',
                style: GoogleFonts.inter(
                    fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white)),
          ),
          const SizedBox(height: 12),
          // Period + location: use Wrap so it wraps on narrow screens
          Wrap(
            spacing: 16,
            runSpacing: 6,
            children: [
              Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.calendar_today_outlined,
                    size: 13, color: AppColors.textMuted),
                const SizedBox(width: 6),
                Text(experience.period,
                    style: GoogleFonts.jetBrainsMono(
                        fontSize: 12, color: AppColors.textMuted)),
              ]),
              Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.location_on_outlined,
                    size: 13, color: AppColors.textMuted),
                const SizedBox(width: 6),
                Text(experience.location,
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.textMuted)),
              ]),
            ],
          ),
          const SizedBox(height: 24),
          ...experience.description.map((point) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        width: 6, height: 6,
                        decoration: const BoxDecoration(
                            gradient: AppColors.accentGradient,
                            shape: BoxShape.circle),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(point,
                          style: GoogleFonts.inter(
                              fontSize: r.bodyFont,
                              color: AppColors.textSecondary,
                              height: 1.8)),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: experience.tech.map((t) => TechChip(label: t)).toList(),
          ),
        ],
      ),
    );
  }
}
