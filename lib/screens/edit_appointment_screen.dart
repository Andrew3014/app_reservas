import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/appointment.dart';
import '../services/appointment_service.dart';
import '../services/notification_service.dart';

class EditAppointmentScreen extends StatefulWidget {
  final Appointment appointment;
  const EditAppointmentScreen({Key? key, required this.appointment}) : super(key: key);

  @override
  State<EditAppointmentScreen> createState() => _EditAppointmentScreenState();
}

class _EditAppointmentScreenState extends State<EditAppointmentScreen> {
  late DateTime selectedDateTime;
  late TextEditingController reasonController;
  final AppointmentService _appointmentService = AppointmentService();
  final NotificationService _notificationService = NotificationService();
  String error = '';

  @override
  void initState() {
    super.initState();
    selectedDateTime = widget.appointment.dateTime;
    reasonController = TextEditingController(text: widget.appointment.reason);
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(selectedDateTime),
      );
      if (time != null) {
        setState(() {
          selectedDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editar Cita')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _pickDateTime,
              child: Text(selectedDateTime.toString()),
            ),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(labelText: 'Motivo'),
              onChanged: (_) {
                if (error.isNotEmpty) setState(() => error = '');
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                setState(() { error = ''; });
                if (reasonController.text.isEmpty) {
                  setState(() { error = 'Completa todos los campos'; });
                  return;
                }
                if (selectedDateTime.isBefore(DateTime.now())) {
                  setState(() { error = 'La fecha y hora deben ser futuras'; });
                  return;
                }
                if (reasonController.text.length > 100) {
                  setState(() { error = 'El motivo no debe superar los 100 caracteres'; });
                  return;
                }
                try {
                  final user = FirebaseAuth.instance.currentUser;
                  if (user == null) throw Exception('No autenticado');
                  final updatedAppointment = Appointment(
                    id: widget.appointment.id,
                    userId: user.uid,
                    dateTime: selectedDateTime,
                    reason: reasonController.text,
                  );
                  await _appointmentService.updateAppointment(updatedAppointment);
                  await _notificationService.scheduleNotification(
                    selectedDateTime,
                    'Recordatorio de cita',
                    'Tienes una cita programada',
                  );
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('¡Cita actualizada!'),
                      content: const Text('Tu cita ha sido actualizada exitosamente.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  ).then((_) => Navigator.pop(context));
                } catch (e) {
                  setState(() { error = 'Error al actualizar cita'; });
                }
              },
              child: const Text('Guardar Cambios'),
            ),
            if (error.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(error, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ]
          ],
        ),
      ),
    );
  }
}

