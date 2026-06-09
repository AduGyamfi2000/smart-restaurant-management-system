import '../entities/reservation.dart';

/// Abstraction over reservation storage.
abstract class ReservationRepository {
  Stream<List<Reservation>> watchReservations();

  Stream<List<Reservation>> watchCustomerReservations(String customerId);

  Future<Reservation> create(Reservation reservation);

  Future<void> updateStatus(String id, ReservationStatus status);
}
