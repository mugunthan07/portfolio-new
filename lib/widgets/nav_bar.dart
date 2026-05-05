import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';

class NavBar extends StatefulWidget {
  final ScrollController scrollController;
  final List<GlobalKey> sectionKeys;

  const NavBar({super.key, required this.scrollController, required this.sectionKeys});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _scrolled = false;
  int _activeIndex = 0;

  final List<String> _navItems = ['About', 'Skills', 'Experience', 'Projects', 'Contact'];

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final isScrolled = widget.scrollController.offset > 60;
    if (isScrolled != _scrolled) setState(() => _scrolled = isScrolled);

    for (int i = widget.sectionKeys.length - 1; i >= 0; i--) {
      final ctx = widget.sectionKeys[i].currentContext;
      if (ctx != null) {
        final box = ctx.findRenderObject() as RenderBox?;
        if (box != null) {
          final pos = box.localToGlobal(Offset.zero);
          if (pos.dy <= 120) {
            if (_activeIndex != i) setState(() => _activeIndex = i);
            break;
          }
        }
      }
    }
  }

  void _scrollToSection(int index) {
    final ctx = widget.sectionKeys[index].currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 700), curve: Curves.easeInOut);
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: _scrolled ? AppColors.surface.withOpacity(0.95) : Colors.transparent,
        border: _scrolled
            ? const Border(bottom: BorderSide(color: AppColors.border, width: 1))
            : null,
        boxShadow: _scrolled
            ? [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20)]
            : [],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: r.hPad, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ShaderMask(
              shaderCallback: (b) => AppColors.accentGradient.createShader(b),
              child: Text('M.',
                  style: GoogleFonts.poppins(
                      fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
            ),
            if (!r.isMobile)
              Row(children: List.generate(_navItems.length, (i) => _NavItem(
                label: _navItems[i],
                isActive: _activeIndex == i,
                onTap: () => _scrollToSection(i),
              )))
            else
              _MobileMenuButton(navItems: _navItems, onItemTap: _scrollToSection),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  const _NavItem({required this.label, required this.isActive, required this.onTap});

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(widget.label,
                style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: widget.isActive ? FontWeight.w600 : FontWeight.w400,
                    color: widget.isActive || _hovering
                        ? AppColors.accent
                        : AppColors.textSecondary)),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 2,
              width: widget.isActive || _hovering ? 20 : 0,
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _MobileMenuButton extends StatelessWidget {
  final List<String> navItems;
  final Function(int) onItemTap;
  const _MobileMenuButton({required this.navItems, required this.onItemTap});

  void _showMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(navItems.length, (i) => ListTile(
              title: Text(navItems[i],
                  style: GoogleFonts.inter(
                      fontSize: 16, color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
              onTap: () { Navigator.pop(context); onItemTap(i); },
            )),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => _showMenu(context),
      icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
    );
  }
}
