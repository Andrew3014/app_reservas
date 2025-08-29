import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/appointment.dart';

class AppointmentService {
  final _db = FirebaseFirestore.instance;

  Future<void> addAppointment(Appointment appointment) async {
    await _db.collection('appointments').add(appointment.toMap());
  }

  Future<void> updateAppointment(Appointment appointment) async {
    await _db.collection('appointments').doc(appointment.id).update(appointment.toMap());
  }

  Future<void> deleteAppointment(String appointmentId) async {
    await _db.collection('appointments').doc(appointmentId).delete();
  }

  Stream<List<Appointment>> getUserAppointments(String userId) {
    return _db
        .collection('appointments')
        .where('userId', isEqualTo: userId)
        .orderBy('dateTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Appointment.fromMap(doc.data(), doc.id))
            .toList());
  }
}
