import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/event_model.dart';

class AddEventScreen extends StatefulWidget {
  final Events? event;

  const AddEventScreen({super.key, this.event});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _descController;
  late TextEditingController _venueController;

  DateTime? selectedDateTime;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.event?.name ?? '');
    _descController = TextEditingController(
      text: widget.event?.description ?? '',
    );
    _venueController = TextEditingController(text: widget.event?.venue ?? '');

    selectedDateTime = widget.event?.dateTime;
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: selectedDateTime ?? DateTime.now(),
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(selectedDateTime ?? DateTime.now()),
    );

    if (time == null) return;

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

  Future<void> _saveEvent() async {
    if (!_formKey.currentState!.validate() || selectedDateTime == null) {
      return;
    }

    final data = {
      'name': _nameController.text.trim(),
      'description': _descController.text.trim(),
      'venue': _venueController.text.trim(),
      'dateTime': Timestamp.fromDate(selectedDateTime!),
    };

    if (widget.event == null) {
      await FirebaseFirestore.instance.collection('Events').add({
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      await FirebaseFirestore.instance
          .collection('Events')
          .doc(widget.event!.id)
          .update(data);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.event != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Event' : 'Add Event'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _field(_nameController, 'Event Name'),
              _field(_descController, 'Description', maxLines: 3),
              _field(_venueController, 'Venue'),

              const SizedBox(height: 16),

              OutlinedButton.icon(
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  selectedDateTime == null
                      ? 'Pick Date & Time'
                      : selectedDateTime.toString(),
                ),
                onPressed: _pickDateTime,
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _saveEvent,
                child: Text(
                  isEdit ? 'Update Event' : 'Create Event',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: (v) => v == null || v.isEmpty ? 'Required field' : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
