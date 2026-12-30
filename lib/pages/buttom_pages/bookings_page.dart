import 'package:bloc_state_management/data/dummy_data.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class BookingsPage extends StatefulWidget {
  const new({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  Color statusColor(String status) {
    if (status == 'Accepted') return const Color(0xFF15803D);
    if (status == 'Pending') return const Color(0xFFB45309);
    return AppColors.grey;
  }

  Widget bookingCard(Booking booking) {
    final Color color = statusColor(booking.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.subject,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  booking.tutor,
                  style: const TextStyle(color: AppColors.grey),
                ),
                const SizedBox(height: 10),
                Text(
                  booking.time,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                if (booking.note.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    'Note: ${booking.note}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              booking.status,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'My bookings',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 20),
            for (final booking in bookings) bookingCard(booking),
          ],
        ),
      ),
    );
  }
}
