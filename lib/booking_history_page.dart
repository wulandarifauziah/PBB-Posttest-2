import 'package:flutter/material.dart';
import 'booking_model.dart';

class BookingHistoryPage extends StatelessWidget {
  static List<Booking> bookings = [
    Booking(
      petName: "Buddy",
      petType: "Dog",
      duration: 3,
      startDate: "2024-01-15",
      endDate: "2024-01-18",
      totalPrice: 225000,
      services: ["Grooming"],
      status: "Completed",
      bookingDate: "2024-01-10",
    ),
    Booking(
      petName: "Whiskers",
      petType: "Cat",
      duration: 2,
      startDate: "2024-01-10",
      endDate: "2024-01-12",
      totalPrice: 80000,
      services: [],
      status: "Completed",
      bookingDate: "2024-01-05",
    ),
    Booking(
      petName: "Max",
      petType: "Dog",
      duration: 5,
      startDate: "2024-01-20",
      endDate: "2024-01-25",
      totalPrice: 325000,
      services: ["Grooming", "Vet Checkup"],
      status: "Upcoming",
      bookingDate: "2024-01-15",
    ),
  ];

  const BookingHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BOOKING HISTORY"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "My Bookings",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "${bookings.length} bookings",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: bookings.isEmpty
                ? Center(
                    child: Text(
                      "No bookings yet",
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    ),
                  )
                : ListView.builder(
                    itemCount: bookings.length,
                    itemBuilder: (context, index) {
                      return BookingCard(booking: bookings[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class BookingCard extends StatelessWidget {
  final Booking booking;

  const BookingCard({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    // Menentukan warna latar belakang status: putih untuk semua
    Color statusBackgroundColor = Colors.white;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white, // putih bersih
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Baris atas: Pet name & Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                booking.petName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBackgroundColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.black),
                ),
                child: Text(
                  booking.status,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            "Booking Date: ${booking.bookingDate}",
            style: TextStyle(fontSize: 14, color: Colors.black),
          ),
          SizedBox(height: 4),
          Text(
            "Period: ${booking.startDate} to ${booking.endDate}",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          SizedBox(height: 4),
          Text(
            "Pet: ${booking.petType} • ${booking.duration} day(s)",
            style: TextStyle(fontSize: 16, color: Colors.black),
          ),
          if (booking.services.isNotEmpty) ...[
            SizedBox(height: 8),
            Text(
              "Additional Services:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: booking.services
                  .map((service) => Text("• $service", style: TextStyle(color: Colors.black)))
                  .toList(),
            ),
          ],
          SizedBox(height: 8),
          Divider(color: Colors.black),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Price:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              Text(
                "Rp ${booking.totalPrice.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
