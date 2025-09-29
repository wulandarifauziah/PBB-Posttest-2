import 'package:flutter/material.dart';
import 'booking_model.dart';
import 'booking_history_page.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  BookingPageState createState() => BookingPageState();
}

class BookingPageState extends State<BookingPage> {
  String _selectedPet = 'Dog';
  bool _groomingService = false;
  bool _vetCheckup = false;

  final TextEditingController _petNameController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  int _calculateDuration() {
    if (_startDateController.text.isEmpty || _endDateController.text.isEmpty) {
      return 0;
    }

    try {
      DateTime start = DateTime.parse(_startDateController.text);
      DateTime end = DateTime.parse(_endDateController.text);
      return end.difference(start).inDays;
    } catch (e) {
      return 0;
    }
  }

  double _calculateTotal() {
    int duration = _calculateDuration();
    if (duration <= 0) return 0;

    double basePrice = _selectedPet == 'Dog' ? 50000 : 40000;
    double durationPrice = basePrice * duration;
    double additionalServices = 0;

    if (_groomingService) additionalServices += 75000;
    if (_vetCheckup) additionalServices += 100000;

    return durationPrice + additionalServices;
  }

  void _bookNow() {
    if (_petNameController.text.isEmpty) {
      _showErrorDialog("Please enter pet name");
      return;
    }

    if (_startDateController.text.isEmpty || _endDateController.text.isEmpty) {
      _showErrorDialog("Please select start and end dates");
      return;
    }

    if (_calculateDuration() <= 0) {
      _showErrorDialog("End date must be after start date");
      return;
    }

    Booking newBooking = Booking(
      petName: _petNameController.text,
      petType: _selectedPet,
      duration: _calculateDuration(),
      startDate: _startDateController.text,
      endDate: _endDateController.text,
      totalPrice: _calculateTotal(),
      services: [
        if (_groomingService) "Grooming",
        if (_vetCheckup) "Vet Checkup",
      ],
      status: "Upcoming",
      bookingDate: DateTime.now().toString().split(' ')[0],
    );

    BookingHistoryPage.bookings.insert(0, newBooking);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Booking Confirmed!"),
        content: Text(
            "Your booking for ${_petNameController.text} has been successfully created!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/history');
            },
            child: const Text("View History"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/home');
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        primaryColor: Colors.black,
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
          secondary: Colors.black,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.all(Colors.black),
          checkColor: WidgetStateProperty.all(Colors.white),
        ),
        radioTheme: RadioThemeData(
          fillColor: WidgetStateProperty.all(Colors.black),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.black,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("BOOK PET CARE"),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: const Text(
                        "Pet Information",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: TextField(
                        controller: _petNameController,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Pet Name',
                          labelStyle: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: RadioListTile<String>(
                              title: const Text('Dog',
                                  style: TextStyle(color: Colors.black)),
                              value: 'Dog',
                              // ignore: deprecated_member_use
                              groupValue: _selectedPet,
                              // ignore: deprecated_member_use
                              onChanged: (value) {
                                setState(() {
                                  _selectedPet = value!;
                                });
                              },
                              activeColor: Colors.black,
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<String>(
                              title: const Text('Cat',
                                  style: TextStyle(color: Colors.black)),
                              value: 'Cat',
                              // ignore: deprecated_member_use
                              groupValue: _selectedPet,
                              // ignore: deprecated_member_use
                              onChanged: (value) {
                                setState(() {
                                  _selectedPet = value!;
                                });
                              },
                              activeColor: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: const Text(
                        "Booking Dates",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: TextField(
                        controller: _startDateController,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Start Date (YYYY-MM-DD)',
                          labelStyle: TextStyle(color: Colors.black),
                          suffixIcon:
                              Icon(Icons.calendar_today, color: Colors.black),
                        ),
                        readOnly: true,
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2025),
                          );
                          if (picked != null) {
                            setState(() {
                              _startDateController.text =
                                  picked.toString().split(' ')[0];
                            });
                          }
                        },
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: TextField(
                        controller: _endDateController,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'End Date (YYYY-MM-DD)',
                          labelStyle: TextStyle(color: Colors.black),
                          suffixIcon:
                              Icon(Icons.calendar_today, color: Colors.black),
                        ),
                        readOnly: true,
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(const Duration(days: 1)),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2025),
                          );
                          if (picked != null) {
                            setState(() {
                              _endDateController.text =
                                  picked.toString().split(' ')[0];
                            });
                          }
                        },
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: const Text(
                        "Additional Services",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: CheckboxListTile(
                        title: const Text("Grooming Service (+ Rp 75.000)",
                            style: TextStyle(color: Colors.black)),
                        value: _groomingService,
                        onChanged: (value) {
                          setState(() {
                            _groomingService = value!;
                          });
                        },
                        activeColor: Colors.black,
                        checkColor: Colors.white,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      child: CheckboxListTile(
                        title: const Text(
                            "Veterinary Checkup (+ Rp 100.000)",
                            style: TextStyle(color: Colors.black)),
                        value: _vetCheckup,
                        onChanged: (value) {
                          setState(() {
                            _vetCheckup = value!;
                          });
                        },
                        activeColor: Colors.black,
                        checkColor: Colors.white,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Price Summary",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Base Price:",
                                    style: TextStyle(color: Colors.black)),
                                Text(
                                    "Rp ${_selectedPet == 'Dog' ? '50.000' : '40.000'}/day",
                                    style:
                                        const TextStyle(color: Colors.black)),
                              ],
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Duration:",
                                    style: TextStyle(color: Colors.black)),
                                Text("${_calculateDuration()} Day(s)",
                                    style:
                                        const TextStyle(color: Colors.black)),
                              ],
                            ),
                          ),
                          if (_groomingService)
                            Container(
                              margin: const EdgeInsets.only(top: 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text("Grooming:",
                                      style: TextStyle(color: Colors.black)),
                                  Text("Rp 75.000",
                                      style: TextStyle(color: Colors.black)),
                                ],
                              ),
                            ),
                          if (_vetCheckup)
                            Container(
                              margin: const EdgeInsets.only(top: 5),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text("Vet Checkup:",
                                      style: TextStyle(color: Colors.black)),
                                  Text("Rp 100.000",
                                      style: TextStyle(color: Colors.black)),
                                ],
                              ),
                            ),
                          Container(
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.only(top: 10),
                            decoration: const BoxDecoration(
                              border: Border(
                                  top: BorderSide(color: Colors.black)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "TOTAL:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                                Text(
                                  "Rp ${_calculateTotal().toStringAsFixed(0).replaceAllMapped(RegExp(r'(\\d{1,3})(?=(\\d{3})+(?!\\d))'), (Match m) => '${m[1]}.')}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _bookNow,
                        child: const Text("BOOK NOW"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
