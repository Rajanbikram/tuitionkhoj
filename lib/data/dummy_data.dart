// Dummy data for the dashboard. Replace with real data from the API later.

class Tutor {
  const new({
    required this.name,
    required this.subject,
    required this.area,
    required this.fee,
    required this.rating,
  });

  final String name;
  final String subject;
  final String area;
  final int fee;
  final double rating;
}

class Booking {
  const new({
    required this.tutor,
    required this.subject,
    required this.time,
    required this.status,
  });

  final String tutor;
  final String subject;
  final String time;
  final String status;
}

const List<String> subjects = ['Maths', 'Science', 'English', 'Computer'];

const List<Tutor> tutors = [
  Tutor(
    name: 'Aarati Sharma',
    subject: 'Maths',
    area: 'Baneshwor',
    fee: 6000,
    rating: 4.9,
  ),
  Tutor(
    name: 'Bikash Thapa',
    subject: 'Science',
    area: 'Lalitpur',
    fee: 5500,
    rating: 4.7,
  ),
  Tutor(
    name: 'Sunita Gurung',
    subject: 'English',
    area: 'Online',
    fee: 4500,
    rating: 4.8,
  ),
  Tutor(
    name: 'Prakash Karki',
    subject: 'Computer',
    area: 'Bhaktapur',
    fee: 7000,
    rating: 4.6,
  ),
  Tutor(
    name: 'Nisha Rai',
    subject: 'Maths',
    area: 'Online',
    fee: 5000,
    rating: 4.5,
  ),
];

const List<Booking> bookings = [
  Booking(
    tutor: 'Aarati Sharma',
    subject: 'Maths',
    time: 'Sunday, 4:00 PM',
    status: 'Accepted',
  ),
  Booking(
    tutor: 'Sunita Gurung',
    subject: 'English',
    time: 'Tuesday, 5:30 PM',
    status: 'Pending',
  ),
  Booking(
    tutor: 'Bikash Thapa',
    subject: 'Science',
    time: 'Friday, 7:00 AM',
    status: 'Completed',
  ),
];
