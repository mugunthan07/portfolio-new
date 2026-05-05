import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../utils/responsive.dart';
import '../widgets/common_widgets.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();
  bool _sending = false;
  bool _sent = false;

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _sendMessage() async {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final message = _messageCtrl.text.trim();
    if (name.isEmpty || email.isEmpty || message.isEmpty) return;

    setState(() => _sending = true);

    final subject = Uri.encodeComponent('Portfolio Contact from $name');
    final body = Uri.encodeComponent(
      'Name: $name\nEmail: $email\n\nMessage:\n$message',
    );
    final mailtoUri = Uri.parse(
      'mailto:${PortfolioData.email}?subject=$subject&body=$body',
    );

    if (await canLaunchUrl(mailtoUri)) {
      await launchUrl(mailtoUri);
      setState(() { _sending = false; _sent = true; });
    } else {
      setState(() => _sending = false);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: r.hPad, vertical: r.vPad),
      child: Column(
        children: [
          const SectionLabel(label: 'Contact'),
          const SizedBox(height: 16),
          Text('Get In Touch',
              style: GoogleFonts.poppins(
                fontSize: r.val(mobile: 28, tablet: 32, desktop: 36),
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              )),
          const SizedBox(height: 16),
          // ConstrainedBox so the subtitle never overflows
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              "Have a project in mind or want to collaborate? Feel free to reach out — "
              "I'm always open to discussing new opportunities.",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: r.bodyFont, color: AppColors.textSecondary, height: 1.8),
            ),
          ),
          SizedBox(height: r.val(mobile: 40, tablet: 48, desktop: 60)),
          r.isMobile
              ? Column(children: [
                  _ContactInfo(onLaunch: _launch),
                  const SizedBox(height: 36),
                  _ContactForm(
                    nameCtrl: _nameCtrl, emailCtrl: _emailCtrl,
                    messageCtrl: _messageCtrl, sending: _sending,
                    sent: _sent, onSend: _sendMessage,
                  ),
                ])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 4, child: _ContactInfo(onLaunch: _launch)),
                    SizedBox(width: r.isTablet ? 36 : 60),
                    Expanded(
                      flex: 6,
                      child: _ContactForm(
                        nameCtrl: _nameCtrl, emailCtrl: _emailCtrl,
                        messageCtrl: _messageCtrl, sending: _sending,
                        sent: _sent, onSend: _sendMessage,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  final Function(String) onLaunch;
  const _ContactInfo({required this.onLaunch});

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Let's connect",
            style: GoogleFonts.poppins(
                fontSize: r.val(mobile: 18, tablet: 20, desktop: 22),
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary)),
        const SizedBox(height: 24),
        _ContactItem(
            icon: Icons.email_outlined,
            label: 'Email',
            value: PortfolioData.email,
            onTap: () => onLaunch('mailto:${PortfolioData.email}')),
        const SizedBox(height: 12),
        _ContactItem(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: PortfolioData.phone,
            onTap: () => onLaunch('tel:${PortfolioData.phone}')),
        const SizedBox(height: 12),
        _ContactItem(
            icon: Icons.location_on_outlined,
            label: 'Location',
            value: PortfolioData.location,
            onTap: null),
        const SizedBox(height: 32),
        Text('Find me on',
            style: GoogleFonts.inter(
                fontSize: 13, color: AppColors.textMuted, fontWeight: FontWeight.w500)),
        const SizedBox(height: 14),
        Wrap(spacing: 10, runSpacing: 10, children: [
          _SocialButton(icon: FontAwesomeIcons.github, label: 'GitHub',
              onTap: () => onLaunch(PortfolioData.githubUrl)),
          _SocialButton(icon: FontAwesomeIcons.linkedin, label: 'LinkedIn',
              onTap: () => onLaunch(PortfolioData.linkedinUrl)),
        ]),
      ],
    );
  }
}

class _ContactItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  const _ContactItem({required this.icon, required this.label, required this.value, this.onTap});

  @override
  State<_ContactItem> createState() => _ContactItemState();
}

class _ContactItemState extends State<_ContactItem> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _hovering ? AppColors.cardHover : AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: _hovering ? AppColors.accent.withOpacity(0.4) : AppColors.border),
          ),
          child: Row(children: [
            Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(widget.icon, color: AppColors.accent, size: 17),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.label,
                    style: GoogleFonts.inter(
                        fontSize: 11, color: AppColors.textMuted,
                        fontWeight: FontWeight.w500, letterSpacing: 0.5)),
                const SizedBox(height: 2),
                Text(widget.value,
                    style: GoogleFonts.inter(
                        fontSize: 13,
                        color: _hovering ? AppColors.accent : AppColors.textPrimary,
                        fontWeight: FontWeight.w500)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final FaIconData icon;
  final String label;
  final VoidCallback onTap;
  const _SocialButton({required this.icon, required this.label, required this.onTap});

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: _hovering ? AppColors.accent.withOpacity(0.15) : AppColors.card,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _hovering ? AppColors.accent : AppColors.border),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            FaIcon(widget.icon, size: 14,
                color: _hovering ? AppColors.accent : AppColors.textSecondary),
            const SizedBox(width: 8),
            Text(widget.label,
                style: GoogleFonts.inter(
                    fontSize: 12,
                    color: _hovering ? AppColors.accent : AppColors.textSecondary,
                    fontWeight: FontWeight.w500)),
          ]),
        ),
      ),
    );
  }
}

class _ContactForm extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController messageCtrl;
  final bool sending;
  final bool sent;
  final VoidCallback onSend;

  const _ContactForm({
    required this.nameCtrl, required this.emailCtrl,
    required this.messageCtrl, required this.sending,
    required this.sent, required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive.of(context);

    if (sent) {
      return Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.success.withOpacity(0.4)),
        ),
        child: Column(children: [
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(Icons.check_rounded, color: AppColors.success, size: 32),
          ),
          const SizedBox(height: 20),
          Text('Email Client Opened!',
              style: GoogleFonts.poppins(
                  fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          Text('Your message has been pre-filled in your email app.\nJust hit Send to reach me!',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 14, color: AppColors.textSecondary, height: 1.6)),
        ]),
      );
    }

    // Stack Name+Email fields vertically on mobile
    final nameEmailFields = r.isMobile
        ? Column(children: [
            _FormField(controller: nameCtrl, label: 'Name', hint: 'Your name', icon: Icons.person_outline_rounded),
            const SizedBox(height: 16),
            _FormField(controller: emailCtrl, label: 'Email', hint: 'your@email.com', icon: Icons.email_outlined),
          ])
        : Row(children: [
            Expanded(child: _FormField(controller: nameCtrl, label: 'Name', hint: 'Your name', icon: Icons.person_outline_rounded)),
            const SizedBox(width: 16),
            Expanded(child: _FormField(controller: emailCtrl, label: 'Email', hint: 'your@email.com', icon: Icons.email_outlined)),
          ]);

    return Container(
      padding: EdgeInsets.all(r.val(mobile: 20, tablet: 24, desktop: 32)),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        nameEmailFields,
        const SizedBox(height: 16),
        _FormField(controller: messageCtrl, label: 'Message',
            hint: 'Tell me about your project...', icon: Icons.message_outlined, maxLines: 5),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: sending
              ? Container(
                  height: 50,
                  decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.circular(8)),
                  child: const Center(
                    child: SizedBox(
                      width: 20, height: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    ),
                  ),
                )
              : GlowButton(label: 'Send Message', onTap: onSend, icon: Icons.send_rounded),
        ),
      ]),
    );
  }
}

class _FormField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final int maxLines;

  const _FormField({
    required this.controller, required this.label,
    required this.hint, required this.icon, this.maxLines = 1,
  });

  @override
  State<_FormField> createState() => _FormFieldState();
}

class _FormFieldState extends State<_FormField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(widget.label,
          style: GoogleFonts.inter(
              fontSize: 12, fontWeight: FontWeight.w600,
              color: AppColors.textSecondary, letterSpacing: 0.5)),
      const SizedBox(height: 8),
      Focus(
        onFocusChange: (f) => setState(() => _focused = f),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _focused ? AppColors.accent.withOpacity(0.6) : AppColors.border,
              width: _focused ? 1.5 : 1,
            ),
            boxShadow: _focused
                ? [BoxShadow(color: AppColors.accent.withOpacity(0.08), blurRadius: 12)]
                : [],
          ),
          child: TextField(
            controller: widget.controller,
            maxLines: widget.maxLines,
            style: GoogleFonts.inter(fontSize: 14, color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted),
              prefixIcon: widget.maxLines == 1
                  ? Icon(widget.icon, size: 18, color: AppColors.textMuted)
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              filled: true,
              fillColor: AppColors.surface,
            ),
          ),
        ),
      ),
    ]);
  }
}
