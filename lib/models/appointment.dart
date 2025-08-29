import 'package:cloud_firestore/cloud_firestore.dart';

class Appointment {
  final String id;
  final String userId;
  final DateTime dateTime;
  final String reason;

  Appointment({
    required this.id,
    required this.userId,
    required this.dateTime,
    required this.reason,
  });

  factory Appointment.fromMap(Map<String, dynamic> data, String id) {
    return Appointment(
      id: id,
      userId: data['userId'] ?? '',
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      reason: data['reason'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'dateTime': dateTime,
      'reason': reason,
    };
  }
}
