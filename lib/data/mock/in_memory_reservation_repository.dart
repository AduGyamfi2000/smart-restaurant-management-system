import 'dart:async';

import '../../domain/entities/reservation.dart';
import '../../domain/repositories/reservation_repository.dart';

/// In-memory [ReservationRepository].
class InMemoryReservationRepository implements ReservationRepository {
  final List<Reservation> _reservations = [];
  final StreamController<List<Reservation>> _controller =
      StreamController<List<Reservation>>.broadcast();

  List<Reservation> get _sorted {
    final copy = [..._reservations];
    copy.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return List.unmodifiable(copy);
  }

  @override
  Stream<List<Reservation>> watchReservations() async* {
    yield _sorted;
    yield* _controller.stream;
  }

  @override
  Stream<List<Reservation>> watchCustomerReservations(
    String customerId,
  ) async* {
    yield* watchReservations().map(
      (reservations) => reservations
          .where((reservation) => reservation.customerId == customerId)
          .toList(),
    );
  }

  @override
  Future<Reservation> create(Reservation reservation) async {
    _reservations.add(reservation);
    _emit();
    return reservation;
  }

  @override
  Future<void> updateStatus(String id, ReservationStatus status) async {
    final index = _reservations.indexWhere((r) => r.id == id);
    if (index < 0) return;
    _reservations[index] = _reservations[index].copyWith(status: status);
    _emit();
  }

  void _emit() => _controller.add(_sorted);
}
