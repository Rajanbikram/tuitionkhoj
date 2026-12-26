// Dummy data for the dashboard. Replace with real data from the API later.

class Tutor {
  const new({
    required this.name,
    required this.subject,
    required this.initials,
    required this.distance,
    required this.fee,
    required this.rating,
    required this.reviews,
    required this.speciality,
    required this.experience,
  });

  final String name;
  final String subject;
  final String initials;
  final double distance; // in km
  final int fee; // per hour
  final double rating;
  final int reviews;
  final String speciality;
  final int experience; // in years
}

class Booking {
  const new({
    required this.tutor,
    required this.subject,
    required this.time,
    required this.status,
    this.note = '',
  });

  final String tutor;
  final String subject;
  final String time;
  final String status;
  final String note;
}

const List<String> subjects = [
  'Physics',
  'Mathematics',
  'Chemistry',
  'Biology',
  'Computer',
  'English',
];

const List<Tutor> tutors = [
  Tutor(
    name: 'Prof. Rajesh Verma',
    subject: 'Physics',
    initials: 'RV',
    distance: 2.4,
    fee: 500,
    rating: 4.9,
    reviews: 128,
    speciality: 'Physics & Math Specialist',
    experience: 10,
  ),
  Tutor(
    name: 'Dr. Priya Sharma',
    subject: 'Chemistry',
    initials: 'PS',
    distance: 3.1,
    fee: 600,
    rating: 4.8,
    reviews: 94,
    speciality: 'Chemistry Specialist',
    experience: 8,
  ),
  Tutor(
    name: 'Amit Singh, M.Tech',
    subject: 'Mathematics',
    initials: 'AS',
    distance: 1.8,
    fee: 450,
    rating: 4.7,
    reviews: 62,
    speciality: 'Mathematics Specialist',
    experience: 6,
  ),
];

// Names of the tutors the student has liked
final Set<String> favouriteTutors = {};

// Not const, because booking a demo class adds to it
final List<Booking> bookings = [
  const Booking(
    tutor: 'Prof. Rajesh Verma',
    subject: 'Physics',
    time: 'Sunday, 4:00 PM',
    status: 'Accepted',
  ),
  const Booking(
    tutor: 'Dr. Priya Sharma',
    subject: 'Chemistry',
    time: 'Tuesday, 5:30 PM',
    status: 'Pending',
  ),
  const Booking(
    tutor: 'Amit Singh, M.Tech',
    subject: 'Mathematics',
    time: 'Friday, 7:00 AM',
    status: 'Completed',
  ),
];
