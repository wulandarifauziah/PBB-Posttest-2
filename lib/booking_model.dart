// booking_model.dart
class Booking {
  final String petName;
  final String petType;
  final int duration;
  final String startDate;
  final String endDate;
  final double totalPrice;
  final List<String> services;
  final String status;
  final String bookingDate;

  Booking({
    required this.petName,
    required this.petType,
    required this.duration,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.services,
    required this.status,
    required this.bookingDate,
  });
}