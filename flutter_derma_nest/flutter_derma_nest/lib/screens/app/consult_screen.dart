import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../constants/colors.dart';
import '../../constants/typography.dart';

class ConsultScreen extends StatelessWidget {
  const ConsultScreen({super.key});

  static const _doctors = [
    _Doctor('Dr. Sarah Johnson', 'Dermatologist', 4.9, 847, 12,
        'Specializes in acne, rosacea & anti-aging treatments',
        ['Acne Treatment', 'Anti-Aging', 'Rosacea'], 150),
    _Doctor('Dr. Michael Chen', 'Cosmetic Dermatologist', 4.8, 623, 8,
        'Expert in cosmetic procedures and skin rejuvenation',
        ['Skin Rejuvenation', 'Chemical Peels', 'Laser Therapy'], 180),
    _Doctor('Dr. Amara Osei', 'Pediatric Dermatologist', 4.7, 512, 10,
        'Focused on sensitive skin conditions and eczema management',
        ['Eczema', 'Sensitive Skin', 'Psoriasis'], 130),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon:
                            const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => context.canPop()
                            ? context.pop()
                            : context.go('/app/skin-result'),
                        padding: EdgeInsets.zero,
                      ),
                      const SizedBox(width: 8),
                      Text('Find a Dermatologist',
                          style: AppText.h2.copyWith(color: Colors.white)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(left: 48),
                    child: Text(
                      'Book a consultation with certified experts',
                      style: AppText.small
                          .copyWith(color: Colors.white.withOpacity(0.75)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Search bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: AppColors.textSecondary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search specialists...',
                              hintStyle: AppText.body.copyWith(
                                  color: AppColors.textLight),
                              border: InputBorder.none,
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Stats row
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                children: [
                  _StatChip(Icons.people_outline, '${_doctors.length} Available'),
                  const SizedBox(width: 8),
                  const _StatChip(Icons.star, 'Top Rated'),
                  const SizedBox(width: 8),
                  const _StatChip(Icons.verified, 'Certified'),
                ],
              ),
            ),

            // List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                itemCount: _doctors.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (ctx, i) => _DoctorCard(doctor: _doctors[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Doctor {
  final String name;
  final String specialty;
  final double rating;
  final int reviews;
  final int experience;
  final String bio;
  final List<String> tags;
  final int consultationFee;

  const _Doctor(this.name, this.specialty, this.rating, this.reviews,
      this.experience, this.bio, this.tags, this.consultationFee);
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatChip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF7F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(label, style: AppText.small.copyWith(color: AppColors.primary)),
        ],
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final _Doctor doctor;

  const _DoctorCard({required this.doctor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DoctorProfileScreen(doctor: doctor),
        ),
      ),
      child: Container(
        decoration: AppColors.cardDecoration,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.primaryLight.withOpacity(0.2),
                  child: Text(
                    doctor.name.split(' ').map((e) => e[0]).take(2).join(),
                    style: AppText.h4.copyWith(color: AppColors.primary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(doctor.name, style: AppText.bodySemiBold),
                      Text(doctor.specialty,
                          style: AppText.small
                              .copyWith(color: AppColors.primary)),
                      Row(
                        children: [
                          const Icon(Icons.star,
                              size: 12, color: Colors.amber),
                          const SizedBox(width: 2),
                          Text(
                            '${doctor.rating} (${doctor.reviews} reviews)',
                            style: AppText.small,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('\$${doctor.consultationFee}',
                        style: AppText.h4.copyWith(color: AppColors.primary)),
                    Text('per session', style: AppText.small),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(doctor.bio, style: AppText.small, maxLines: 2),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              children: doctor.tags
                  .map((t) => Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF7F0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(t,
                            style: AppText.small
                                .copyWith(color: AppColors.primary)),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Doctor Profile ──────────────────────────────────────────────────────────

class DoctorProfileScreen extends StatelessWidget {
  final _Doctor doctor;

  const DoctorProfileScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.canPop(context)
                              ? Navigator.pop(context)
                              : context.go('/app/consult'),
                          padding: EdgeInsets.zero,
                        ),
                        const Spacer(),
                        const Icon(Icons.more_vert, color: Colors.white),
                      ],
                    ),
                    const SizedBox(height: 12),
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      child: Text(
                        doctor.name.split(' ').map((e) => e[0]).take(2).join(),
                        style: AppText.h1.copyWith(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(doctor.name,
                        style: AppText.h2.copyWith(color: Colors.white)),
                    Text(doctor.specialty,
                        style: AppText.subtitle
                            .copyWith(color: Colors.white.withOpacity(0.8))),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _StatPill('${doctor.experience}y', 'Experience'),
                        const SizedBox(width: 12),
                        _StatPill('${doctor.rating}', 'Rating'),
                        const SizedBox(width: 12),
                        _StatPill('${doctor.reviews}+', 'Reviews'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About', style: AppText.h4),
                  const SizedBox(height: 8),
                  Text(doctor.bio, style: AppText.body),
                  const SizedBox(height: 20),
                  Text('Specialties', style: AppText.h4),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: doctor.tags
                        .map((t) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEEF7F0),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(t,
                                  style: AppText.small
                                      .copyWith(color: AppColors.primary)),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Consultation Fee',
                                style: AppText.small
                                    .copyWith(color: Colors.white.withOpacity(0.7))),
                            Text('\$${doctor.consultationFee}/session',
                                style: AppText.h2.copyWith(color: Colors.white)),
                          ],
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  BookingScreen(doctorName: doctor.name),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Book Now',
                              style: AppText.bodySemiBold
                                  .copyWith(color: AppColors.primary),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String value;
  final String label;

  const _StatPill(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value,
              style: AppText.bodySemiBold.copyWith(color: Colors.white)),
          Text(label,
              style:
                  AppText.small.copyWith(color: Colors.white.withOpacity(0.7))),
        ],
      ),
    );
  }
}

// ─── Booking ─────────────────────────────────────────────────────────────────

class BookingScreen extends StatefulWidget {
  final String doctorName;

  const BookingScreen({super.key, required this.doctorName});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _selectedDate = -1;
  int _selectedSlot = -1;
  String _selectedType = 'Video Consultation';
  bool _loading = false;

  static const _slots = [
    '09:00 AM', '09:30 AM', '10:00 AM', '10:30 AM',
    '11:00 AM', '02:00 PM', '02:30 PM', '03:00 PM',
  ];

  static const _types = ['Video Consultation', 'In-Person', 'Phone Call'];

  List<DateTime> get _dates {
    final now = DateTime.now();
    return List.generate(7, (i) => now.add(Duration(days: i + 1)));
  }

  String _dayLabel(DateTime d) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[d.weekday - 1];
  }

  Future<void> _handleBook() async {
    if (_selectedDate < 0 || _selectedSlot < 0) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _loading = false);
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: AppColors.success, size: 56),
              const SizedBox(height: 12),
              Text('Booking Confirmed!',
                  style: AppText.h3, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                'Your appointment with ${widget.doctorName} has been confirmed.',
                textAlign: TextAlign.center,
                style: AppText.subtitle,
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text('Done',
                      textAlign: TextAlign.center,
                      style: AppText.buttonText),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final dates = _dates;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.canPop(context)
                        ? Navigator.pop(context)
                        : context.go('/app/consult'),
                    padding: EdgeInsets.zero,
                  ),
                  const SizedBox(width: 8),
                  Text('Book Appointment',
                      style: AppText.h2.copyWith(color: Colors.white)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Consultation Type', style: AppText.h4),
                    const SizedBox(height: 10),
                    Row(
                      children: _types.map((t) {
                        final active = _selectedType == t;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _selectedType = t),
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10),
                              decoration: BoxDecoration(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.backgroundSecondary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                t,
                                textAlign: TextAlign.center,
                                style: AppText.small.copyWith(
                                    color: active
                                        ? Colors.white
                                        : AppColors.text),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    Text('Select Date', style: AppText.h4),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 76,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: dates.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (_, i) {
                          final active = _selectedDate == i;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedDate = i),
                            child: Container(
                              width: 56,
                              decoration: BoxDecoration(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.backgroundCard,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                    color: active
                                        ? AppColors.primary
                                        : AppColors.border),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _dayLabel(dates[i]),
                                    style: AppText.small.copyWith(
                                        color: active
                                            ? Colors.white
                                            : AppColors.textSecondary),
                                  ),
                                  Text(
                                    '${dates[i].day}',
                                    style: AppText.h4.copyWith(
                                        color: active
                                            ? Colors.white
                                            : AppColors.text),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text('Available Times', style: AppText.h4),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: 4,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 2.5,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: List.generate(_slots.length, (i) {
                        final active = _selectedSlot == i;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedSlot = i),
                          child: Container(
                            decoration: BoxDecoration(
                              color: active
                                  ? AppColors.primary
                                  : AppColors.backgroundCard,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: active
                                      ? AppColors.primary
                                      : AppColors.border),
                            ),
                            child: Center(
                              child: Text(
                                _slots[i],
                                style: AppText.small.copyWith(
                                    color: active
                                        ? Colors.white
                                        : AppColors.text),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),

                    GestureDetector(
                      onTap: _selectedDate >= 0 && _selectedSlot >= 0
                          ? _handleBook
                          : null,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          gradient: _selectedDate >= 0 && _selectedSlot >= 0
                              ? AppColors.primaryGradient
                              : const LinearGradient(
                                  colors: [
                                    Color(0xFF9CA3AF),
                                    Color(0xFF6B7280)
                                  ]),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: _loading
                            ? const Center(
                                child: SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                      color: Colors.white, strokeWidth: 2.5),
                                ),
                              )
                            : Text(
                                'Confirm Booking',
                                textAlign: TextAlign.center,
                                style: AppText.buttonText,
                              ),
                      ),
                    ),
                    const SizedBox(height: 24),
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
