import 'package:flutter/material.dart';
import '../theme/edgego_theme.dart';

class EdgeGoLandingPage extends StatelessWidget {
  const EdgeGoLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EdgeGoTheme.surfaceWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildNavBar(context),
              _buildHeroSection(context),
              _buildSocialProofBar(context),
              _buildPainPointsSection(context),
              _buildOutcomesSection(context),
              _buildFeatureBucketsSection(context),
              _buildPricingSection(context),
              _buildFAQSection(context),
              _buildFinalCTA(context),
              _buildFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────
  // NAV BAR
  // ──────────────────────────────────────────────
  Widget _buildNavBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: EdgeGoTheme.surfaceWhite,
      child: Row(
        children: [
          // Logo mark
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  EdgeGoTheme.accentAmber,
                  EdgeGoTheme.accentTeal,
                ],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text(
                'E',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'EdgeGo',
            style: TextStyle(
              color: EdgeGoTheme.primaryNavy,
              fontWeight: FontWeight.w800,
              fontSize: 22,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: EdgeGoTheme.primaryNavy,
              side: const BorderSide(
                color: EdgeGoTheme.borderLight,
                width: 1.5,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Log In',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // HERO SECTION
  // ──────────────────────────────────────────────
  Widget _buildHeroSection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            EdgeGoTheme.primaryNavy,
            EdgeGoTheme.secondarySlate,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Decorative gradient orbs
          Positioned(
            top: -80,
            right: -60,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    EdgeGoTheme.accentAmber.withValues(alpha: 0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -40,
            left: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    EdgeGoTheme.accentTeal.withValues(alpha: 0.12),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 56),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: EdgeGoTheme.accentAmber.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: EdgeGoTheme.accentAmber.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Text(
                    'GO-TO-MARKET OS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: EdgeGoTheme.accentAmber,
                      letterSpacing: 1.8,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Headline
                const Text(
                  'Go-to-market,\nhandled.',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                    color: Colors.white,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 20),
                // Sub-headline
                Text(
                  'EdgeGo is a sales + service system that captures leads, automates follow-up, and keeps your pipeline moving.',
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.6,
                    color: Colors.white.withValues(alpha: 0.75),
                  ),
                ),
                const SizedBox(height: 36),
                // Primary CTA
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: EdgeGoTheme.accentAmber,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Start Free',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 20),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Secondary CTA
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Book a Demo',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Trust line
                Center(
                  child: Text(
                    'No credit card required  •  Setup in minutes',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // SOCIAL PROOF BAR
  // ──────────────────────────────────────────────
  Widget _buildSocialProofBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(
        color: EdgeGoTheme.surfaceLight,
        border: Border(
          bottom: BorderSide(color: EdgeGoTheme.borderLight, width: 1),
        ),
      ),
      child: Column(
        children: [
          Text(
            'BUILT FOR RELATIONSHIP-DRIVEN BUSINESSES',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: EdgeGoTheme.textMuted,
              letterSpacing: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildProofStat('Faster', 'Response\nTimes', Icons.bolt_rounded),
              _buildProofStat(
                  'Fewer', 'Missed\nLeads', Icons.trending_up_rounded),
              _buildProofStat(
                  'More', 'Booked\nCalls', Icons.calendar_today_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProofStat(String bigText, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 24, color: EdgeGoTheme.accentTeal),
        const SizedBox(height: 8),
        Text(
          bigText,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: EdgeGoTheme.primaryNavy,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: EdgeGoTheme.textSecondary,
            fontWeight: FontWeight.w500,
            height: 1.3,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // ──────────────────────────────────────────────
  // PAIN POINTS — "The Problem"
  // ──────────────────────────────────────────────
  Widget _buildPainPointsSection(BuildContext context) {
    final pains = [
      '"Leads slip through the cracks."',
      '"I\'m inconsistent on follow-up."',
      '"I don\'t know what stage deals are in."',
      '"My calendar is a mess."',
      '"I need a real system, not more apps."',
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 56),
      color: EdgeGoTheme.surfaceWhite,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: EdgeGoTheme.primaryNavy.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'THE PROBLEM',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: EdgeGoTheme.textSecondary,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Sound familiar?',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: EdgeGoTheme.primaryNavy,
              letterSpacing: -0.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Most operators don\'t need more features—they need a packaged operating system.',
            style: TextStyle(
              fontSize: 15,
              color: EdgeGoTheme.textSecondary,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ...pains.map(
            (pain) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: EdgeGoTheme.surfaceLight,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: EdgeGoTheme.borderLight),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.format_quote_rounded,
                      size: 20,
                      color: EdgeGoTheme.accentAmber.withValues(alpha: 0.6),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        pain,
                        style: TextStyle(
                          fontSize: 15,
                          fontStyle: FontStyle.italic,
                          color: EdgeGoTheme.textPrimary,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // OUTCOMES — "What EdgeGo Delivers"
  // ──────────────────────────────────────────────
  Widget _buildOutcomesSection(BuildContext context) {
    final outcomes = [
      _OutcomeItem(
        icon: Icons.catching_pokemon,
        title: 'Lead Capture Everywhere',
        desc: 'Forms, landing pages, chat, inbound routing—capture every opportunity.',
      ),
      _OutcomeItem(
        icon: Icons.autorenew_rounded,
        title: 'Follow-Up Runs Automatically',
        desc: 'Text + email sequences, reminders, and nurture—without lifting a finger.',
      ),
      _OutcomeItem(
        icon: Icons.visibility_rounded,
        title: 'Pipeline You Can See',
        desc: 'Stages, tasks, notes, and accountability in one clear view.',
      ),
      _OutcomeItem(
        icon: Icons.calendar_month_rounded,
        title: 'Appointments Without Back-and-Forth',
        desc: 'Calendars, confirmations, and reschedules that just work.',
      ),
      _OutcomeItem(
        icon: Icons.repeat_rounded,
        title: 'Consistent Customer Experience',
        desc: 'Review requests, reactivation campaigns, and retention on autopilot.',
      ),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 56),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            EdgeGoTheme.primaryNavy,
            EdgeGoTheme.secondarySlate.withValues(alpha: 0.95),
          ],
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: EdgeGoTheme.accentTeal.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: EdgeGoTheme.accentTeal.withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              'WHAT YOU GET',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: EdgeGoTheme.accentTeal,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Five pillars.\nOne system.',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
              height: 1.15,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Everything a relationship-driven business needs to grow—without juggling five tools.',
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withValues(alpha: 0.65),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          ...outcomes.asMap().entries.map(
            (entry) {
              final item = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: EdgeGoTheme.accentTeal.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          item.icon,
                          size: 24,
                          color: EdgeGoTheme.accentTeal,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.desc,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withValues(alpha: 0.6),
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
            },
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // FEATURE BUCKETS
  // ──────────────────────────────────────────────
  Widget _buildFeatureBucketsSection(BuildContext context) {
    final buckets = [
      _FeatureBucket(
        label: 'Capture',
        icon: Icons.input_rounded,
        color: const Color(0xFF3B82F6),
        items: ['Forms & landing pages', 'Live chat widget', 'Inbound routing'],
      ),
      _FeatureBucket(
        label: 'Follow-Up',
        icon: Icons.send_rounded,
        color: EdgeGoTheme.accentAmber,
        items: [
          'SMS + email sequences',
          'Smart reminders',
          'Nurture campaigns',
        ],
      ),
      _FeatureBucket(
        label: 'Pipeline',
        icon: Icons.view_kanban_rounded,
        color: const Color(0xFF8B5CF6),
        items: [
          'Deal stages & tasks',
          'Notes & activity log',
          'Team accountability',
        ],
      ),
      _FeatureBucket(
        label: 'Booking',
        icon: Icons.event_available_rounded,
        color: EdgeGoTheme.accentTeal,
        items: [
          'Online scheduling',
          'Auto confirmations',
          'Reschedule handling',
        ],
      ),
      _FeatureBucket(
        label: 'Reputation',
        icon: Icons.star_rounded,
        color: const Color(0xFFF59E0B),
        items: [
          'Review requests',
          'Reactivation campaigns',
          'Retention workflows',
        ],
      ),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 56),
      color: EdgeGoTheme.surfaceWhite,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: EdgeGoTheme.accentAmber.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'THE SYSTEM',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: EdgeGoTheme.accentAmber,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'One platform.\nFive engines.',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: EdgeGoTheme.primaryNavy,
              letterSpacing: -0.5,
              height: 1.15,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Operational discipline packaged into a usable system.',
            style: TextStyle(
              fontSize: 15,
              color: EdgeGoTheme.textSecondary,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          ...buckets.map(
            (bucket) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: EdgeGoTheme.surfaceWhite,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: EdgeGoTheme.borderLight),
                  boxShadow: [
                    BoxShadow(
                      color: bucket.color.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: bucket.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            bucket.icon,
                            size: 24,
                            color: bucket.color,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          bucket.label,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: EdgeGoTheme.primaryNavy,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ...bucket.items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Icon(
                              Icons.check_rounded,
                              size: 18,
                              color: bucket.color,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                item,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: EdgeGoTheme.textSecondary,
                                  height: 1.4,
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
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // PRICING SECTION
  // ──────────────────────────────────────────────
  Widget _buildPricingSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 56),
      color: EdgeGoTheme.surfaceLight,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: EdgeGoTheme.primaryNavy.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'PRICING',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: EdgeGoTheme.textSecondary,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Pick the plan\nthat fits your stage.',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: EdgeGoTheme.primaryNavy,
              letterSpacing: -0.5,
              height: 1.15,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'All plans include the core EdgeGo platform. Upgrade as you grow.',
            style: TextStyle(
              fontSize: 15,
              color: EdgeGoTheme.textSecondary,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),

          // Starter
          _buildPricingCard(
            context,
            tier: 'Starter',
            tagline: 'System basics',
            price: '97',
            accent: EdgeGoTheme.starterBlue,
            features: [
              'Pipeline management',
              'Lead capture forms',
              'Basic email sequences',
              'Calendar booking',
              'Contact management',
            ],
            ctaLabel: 'Start with Starter',
            highlighted: false,
          ),
          const SizedBox(height: 16),

          // Growth — highlighted
          _buildPricingCard(
            context,
            tier: 'Growth',
            tagline: 'Automation + campaigns',
            price: '197',
            accent: EdgeGoTheme.growthAmber,
            features: [
              'Everything in Starter',
              'SMS + email automation',
              'Multi-step campaigns',
              'Review request workflows',
              'Reactivation sequences',
              'Reporting dashboard',
            ],
            ctaLabel: 'Start with Growth',
            highlighted: true,
          ),
          const SizedBox(height: 16),

          // Scale
          _buildPricingCard(
            context,
            tier: 'Scale',
            tagline: 'Team workflows + advanced ops',
            price: '297',
            accent: EdgeGoTheme.scaleTeal,
            features: [
              'Everything in Growth',
              'Team permissions & seats',
              'Advanced pipeline rules',
              'Custom workflow builder',
              'Priority support',
              'Dedicated onboarding',
            ],
            ctaLabel: 'Start with Scale',
            highlighted: false,
          ),

          const SizedBox(height: 32),

          // Activation callout
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: EdgeGoTheme.surfaceWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: EdgeGoTheme.accentAmber.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.rocket_launch_rounded,
                        size: 22, color: EdgeGoTheme.accentAmber),
                    const SizedBox(width: 10),
                    Text(
                      'Activation',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: EdgeGoTheme.primaryNavy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'One-time implementation to get your system configured, workflows built, and pipeline live. Recommended for serious buyers.',
                  style: TextStyle(
                    fontSize: 14,
                    color: EdgeGoTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Managed Ops callout
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: EdgeGoTheme.surfaceWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: EdgeGoTheme.accentTeal.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.support_agent_rounded,
                        size: 22, color: EdgeGoTheme.accentTeal),
                    const SizedBox(width: 10),
                    Text(
                      'Managed Ops (EdgeIntel)',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: EdgeGoTheme.primaryNavy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Premium service wrapper—we run your campaigns, optimize your workflows, and manage your go-to-market operations.',
                  style: TextStyle(
                    fontSize: 14,
                    color: EdgeGoTheme.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard(
    BuildContext context, {
    required String tier,
    required String tagline,
    required String price,
    required Color accent,
    required List<String> features,
    required String ctaLabel,
    required bool highlighted,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: highlighted ? EdgeGoTheme.primaryNavy : EdgeGoTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: highlighted
            ? Border.all(color: accent, width: 2)
            : Border.all(color: EdgeGoTheme.borderLight),
        boxShadow: highlighted
            ? [
                BoxShadow(
                  color: accent.withValues(alpha: 0.2),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (highlighted)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'MOST POPULAR',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          Text(
            tier,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: highlighted ? Colors.white : EdgeGoTheme.primaryNavy,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            tagline,
            style: TextStyle(
              fontSize: 14,
              color: highlighted
                  ? Colors.white.withValues(alpha: 0.6)
                  : EdgeGoTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$$price',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: highlighted ? Colors.white : EdgeGoTheme.primaryNavy,
                  height: 1,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4, left: 4),
                child: Text(
                  '/mo',
                  style: TextStyle(
                    fontSize: 14,
                    color: highlighted
                        ? Colors.white.withValues(alpha: 0.5)
                        : EdgeGoTheme.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...features.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: accent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      f,
                      style: TextStyle(
                        fontSize: 14,
                        color: highlighted
                            ? Colors.white.withValues(alpha: 0.8)
                            : EdgeGoTheme.textPrimary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: highlighted ? accent : EdgeGoTheme.primaryNavy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                ctaLabel,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // FAQ / OBJECTIONS
  // ──────────────────────────────────────────────
  Widget _buildFAQSection(BuildContext context) {
    final faqs = [
      _FAQ(
        q: 'I already have tools.',
        a: 'EdgeGo isn\'t "another tool." It\'s the system that connects your pipeline and follow-up so leads don\'t fall through.',
      ),
      _FAQ(
        q: 'I\'m not techy.',
        a: 'That\'s why it\'s packaged. You\'re not building from scratch—we set it up as a working system.',
      ),
      _FAQ(
        q: 'I can do this myself.',
        a: 'You can. The question is: do you want this living in your head... or running automatically every day?',
      ),
      _FAQ(
        q: 'Why pay monthly?',
        a: 'Because growth is operational. EdgeGo is the infrastructure that keeps your go-to-market running consistently.',
      ),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 56),
      color: EdgeGoTheme.surfaceWhite,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: EdgeGoTheme.primaryNavy.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'FAQ',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: EdgeGoTheme.textSecondary,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Questions we hear\n(and honest answers).',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: EdgeGoTheme.primaryNavy,
              letterSpacing: -0.5,
              height: 1.15,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ...faqs.map(
            (faq) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: EdgeGoTheme.surfaceLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: EdgeGoTheme.borderLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      faq.q,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: EdgeGoTheme.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      faq.a,
                      style: TextStyle(
                        fontSize: 14,
                        color: EdgeGoTheme.textSecondary,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // FINAL CTA
  // ──────────────────────────────────────────────
  Widget _buildFinalCTA(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 56, 24, 56),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            EdgeGoTheme.primaryNavy,
            EdgeGoTheme.secondarySlate,
          ],
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Where relationships\nturn into revenue.',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
              height: 1.15,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'Built from real go-to-market work: sales execution, operations discipline, and relationship-first growth—packaged into one system.',
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withValues(alpha: 0.65),
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: EdgeGoTheme.accentAmber,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Start Free Today',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 1.5,
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Book a Demo',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'No credit card required  •  Cancel anytime',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.45),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────
  // FOOTER
  // ──────────────────────────────────────────────
  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      color: const Color(0xFF0A1420),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      EdgeGoTheme.accentAmber,
                      EdgeGoTheme.accentTeal,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Text(
                    'E',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'EdgeGo',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Go-to-Market OS — A sales + service system that captures leads, automates follow-up, and keeps your pipeline moving.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.4),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Divider(color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 16),
          Text(
            '© 2026 EdgeGo. All rights reserved.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────
// Helper data classes
// ──────────────────────────────────────────────
class _OutcomeItem {
  final IconData icon;
  final String title;
  final String desc;
  const _OutcomeItem({
    required this.icon,
    required this.title,
    required this.desc,
  });
}

class _FeatureBucket {
  final String label;
  final IconData icon;
  final Color color;
  final List<String> items;
  const _FeatureBucket({
    required this.label,
    required this.icon,
    required this.color,
    required this.items,
  });
}

class _FAQ {
  final String q;
  final String a;
  const _FAQ({required this.q, required this.a});
}
