// ignore_for_file: unused_field

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mini_events_registration_app/database/event_database.dart';
import 'package:mini_events_registration_app/modales/event_regesration_models.dart';

class EventRegistrationScreen extends StatefulWidget {
  const EventRegistrationScreen({super.key});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  File? _imageFile;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      _imageFile = File(image!.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register Event"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: _imageFile == null
                    ? IconButton(
                        icon: const Icon(Icons.camera_alt, size: 50),
                        onPressed: pickImage,
                      )
                    : Image.file(_imageFile!, fit: BoxFit.cover),
              ),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Event Title"),
                validator: (val) => val!.isEmpty ? "Enter title" : null,
              ),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: "Location"),
              ),
              // pick date
              ListTile(
                title: Text(
                  _selectedDate == null
                      ? "Pick a date"
                      : "Date: ${_selectedDate!.toLocal()}".split(" ")[0],
                ),

                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                    initialDate: DateTime.now(),
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedDate = picked;
                    });
                  }
                },
              ),
              // picke time
              ListTile(
                title: Text(
                  _selectedTime == null
                      ? "Pick a Time"
                      : "Time: ${_selectedTime!.format(context)}",
                ),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedTime = picked;
                    });
                  }
                },
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () async {
                  if ((_formKey.currentState!.validate() &&
                      _selectedDate != null &&
                      _selectedTime != null &&
                      _imageFile != null)) {
                    final events = Event(
                      eventTitle: _titleController.text,
                      description: _descController.text,
                      eventDate: _selectedDate!.toIso8601String().split('T')[0],
                      eventTime: _selectedTime!.format(context),
                      location: _locationController.text,
                      imagePath: _imageFile!.path,
                    );

                    await DBHelper.instance.insertEvent(events);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EventRegistrationScreen(),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please fill all fields")),
                    );
                  }
                },

                child: Text('Save Event'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
