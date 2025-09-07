import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({super.key});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController();
  final reason = TextEditingController();
  final time = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: Form(
        key: form,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          TextFormField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Patient Name'),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          SizedBox(height: 10),
          TextFormField(
            controller: reason,
            decoration: const InputDecoration(labelText: 'Reason/Symptoms'),
            onTap: () {
              SystemChannels.textInput.invokeMethod('TextInput.show');
            },
          ),
          SizedBox(height: 10),
          TextFormField(
              controller: time,
              decoration: const InputDecoration(labelText: 'Preferred Time')),
          SizedBox(height: 10),
          TextFormField(
              controller: reason,
              decoration: const InputDecoration(labelText: 'Doctor Name')),
          const SizedBox(height: 25),
          FilledButton(onPressed: () {}, child: const Text('Submit')),
        ]),
      ),
    );
  }
}
