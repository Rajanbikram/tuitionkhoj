import 'package:bloc_state_management/data/dummy_data.dart';
import 'package:bloc_state_management/pages/login_page.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const Map<String, TimeOfDay> timeSlots = {
  '10:00 AM': TimeOfDay(hour: 10, minute: 0),
  '04:00 PM': TimeOfDay(hour: 16, minute: 0),
  '06:30 PM': TimeOfDay(hour: 18, minute: 30),
};

// Shows one tutor and lets the student book a demo class
class ProfilePage extends StatefulWidget {
  const new({required this.tutor, this.onBack, super.key});

  final Tutor tutor;

  // Set only when the page is the Profile tab, where there is no page to pop
  final VoidCallback? onBack;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController noteController = TextEditingController();
  DateTime date = DateTime.now().add(const Duration(days: 1));
  String slot = timeSlots.keys.first;

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  // 18/11/2026
  String get dateText {
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void goBack() {
    final VoidCallback? onBack = widget.onBack;
    if (onBack != null) {
      onBack();
    } else {
      Navigator.pop(context);
    }
  }

  void logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
    );
  }

  Future<void> pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null && mounted) {
      setState(() {
        date = picked;
      });
    }
  }

  void toggleFavourite() {
    final String name = widget.tutor.name;
    setState(() {
      if (!favouriteTutors.remove(name)) favouriteTutors.add(name);
    });
  }

  void bookDemo() {
    final TimeOfDay time = timeSlots[slot]!;
    final DateTime start = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (start.isBefore(DateTime.now())) {
      showMessage('That time has passed. Please pick a later one.');
      return;
    }

    bookings.add(
      Booking(
        tutor: widget.tutor.name,
        subject: widget.tutor.subject,
        time: '$dateText, $slot',
        status: 'Pending',
        note: noteController.text.trim(),
      ),
    );
    showMessage('Demo class requested');
    goBack();
  }

  Widget roundButton(
    IconData icon,
    String tooltip,
    VoidCallback onPressed, {
    Color color = Colors.white,
  }) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 20),
      style: IconButton.styleFrom(
        foregroundColor: color,
        backgroundColor: Colors.white.withValues(alpha: 0.25),
      ),
    );
  }

  Widget header() {
    final Tutor tutor = widget.tutor;
    final bool liked = favouriteTutors.contains(tutor.name);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                roundButton(
                  Icons.chevron_left,
                  'Back',
                  goBack,
                ),
                roundButton(
                  Icons.favorite,
                  liked ? 'Remove favourite' : 'Add favourite',
                  toggleFavourite,
                  color: liked ? const Color(0xFFE11D48) : Colors.white,
                ),
                const Text(
                  'Tutor Profile',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                // Initials until we have tutor photos
                Container(
                  width: 64,
                  height: 64,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.light,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Text(
                    tutor.initials,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tutor.name,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${tutor.speciality} • ${tutor.experience}+ Yrs Exp',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              size: 14,
                              color: Color(0xFFFFD54F),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${tutor.rating} (${tutor.reviews} Reviews)',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget label(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.dark,
        ),
      ),
    );
  }

  Widget slotButton(String text) {
    final bool selected = text == slot;

    return Expanded(
      child: OutlinedButton(
        onPressed: () {
          setState(() {
            slot = text;
          });
        },
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: const Size(0, 44),
          foregroundColor: selected ? AppColors.primary : AppColors.dark,
          backgroundColor: selected ? AppColors.light : Colors.white,
          side: BorderSide(color: selected ? AppColors.blue : AppColors.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: selected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        child: Text(text),
      ),
    );
  }

  Widget form() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '₹${widget.tutor.fee}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.dark,
                ),
              ),
              const Text(
                ' /1-hr Demo',
                style: TextStyle(fontSize: 13, color: AppColors.lightGrey),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFBBF7D0)),
                ),
                child: const Text(
                  'Available Today',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF15803D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.border),
          label('Select Date'),
          OutlinedButton(
            onPressed: pickDate,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              foregroundColor: AppColors.dark,
              backgroundColor: Colors.white,
              side: const BorderSide(color: AppColors.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.calendar_today_outlined, size: 18),
                Text(dateText),
              ],
            ),
          ),
          label('Time Slot'),
          Row(
            spacing: 10,
            children: [for (final text in timeSlots.keys) slotButton(text)],
          ),
          label('Note for Tutor'),
          TextField(
            controller: noteController,
            textCapitalization: TextCapitalization.sentences,
          ),
          if (widget.onBack != null) ...[
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: logout,
                child: const Text('Log Out'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          // Blue behind the rounded corners of the white sheet
          child: ColoredBox(
            color: AppColors.blue,
            child: Column(children: [header(), form()]),
          ),
        ),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: bookDemo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text('Book Demo Class'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => showMessage('Chat is coming soon'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    foregroundColor: AppColors.blue,
                    side: const BorderSide(color: AppColors.blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Chat with Tutor'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
