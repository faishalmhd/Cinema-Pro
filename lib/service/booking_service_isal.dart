import 'package:firebase_auth/firebase_auth.dart';
import "package:cloud_firestore/cloud_firestore.dart";

class BookingServiceIsal {
  Future bookingMovie_Isal({
    required String movieTitle,
    required int basePrice,
    required List<String> selectedSeats,
  }) async {
    int totalBase_isal = basePrice * selectedSeats.length;
    int tax_isal = 0;
    double discount_isal = 0;

    if (movieTitle.length > 10) {
      tax_isal = selectedSeats.length * 2500;
    }

    for (var seat_isal in selectedSeats) {
      String numberString_isal = seat_isal.substring(1);
      int seatNumber_isal = int.tryParse(numberString_isal) ?? 1;
      if (seatNumber_isal % 2 == 0) {
        discount_isal += basePrice * 0.1;
      }
    }
    double finalPrice = (totalBase_isal + tax_isal) - discount_isal;

    final String bookingId = "BK-${DateTime.now().millisecondsSinceEpoch}";
    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection('bookings').add({
      'booking_id': bookingId,
      'user_id': user?.uid,
      'movie_title': movieTitle,
      'seats': selectedSeats,
      'total_price': finalPrice,
      'booking_date': FieldValue.serverTimestamp(),
    });

    return true;
  }
}
