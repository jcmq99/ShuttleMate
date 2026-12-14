import 'package:flutter/material.dart';

import '../models/shuttle.dart';

class AddEditShuttleScreen extends StatefulWidget {
  final Shuttle? shuttle;

  const AddEditShuttleScreen({super.key, this.shuttle});

  @override
  State<AddEditShuttleScreen> createState() => _AddEditShuttleScreenState();
}

class _AddEditShuttleScreenState extends State<AddEditShuttleScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _routeController;
  late TextEditingController _dayController;
  late TextEditingController _stopController;

  String _selectedTime = '';
  String? _selectedBusType;

  @override
  void initState() {
    super.initState();

    // Fill in existing shuttle details when editing.
    _routeController = TextEditingController(text: widget.shuttle?.route ?? '');

    _dayController = TextEditingController(text: widget.shuttle?.day ?? '');

    _stopController = TextEditingController(text: widget.shuttle?.stop ?? '');

    _selectedTime = widget.shuttle?.time ?? '';
    _selectedBusType = widget.shuttle?.busType;
  }

  @override
  void dispose() {
    _routeController.dispose();
    _dayController.dispose();
    _stopController.dispose();
    super.dispose();
  }

  // Open time picker.
  Future<void> _pickTime() async {
    TimeOfDay initialTime = TimeOfDay.now();

    // Use existing time when editing
    if (_selectedTime.isNotEmpty) {
      final parts = _selectedTime.split(':');

      initialTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
    }

    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (pickedTime != null) {
      setState(() {
        _selectedTime =
            '${pickedTime.hour.toString().padLeft(2, '0')}:'
            '${pickedTime.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  // Save shuttle details.
  void _saveShuttle() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final shuttle = Shuttle(
      route: _routeController.text.trim(),
      time: _selectedTime,
      day: _dayController.text.trim(),
      stop: _stopController.text.trim(),
      busType: _selectedBusType!,
    );

    Navigator.pop(context, shuttle);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.shuttle != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        title: Text(isEditing ? 'Edit Shuttle' : 'Add Shuttle'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Shuttle Information',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              Text(
                isEditing
                    ? 'Update the shuttle schedule details.'
                    : 'Enter the details of the new shuttle schedule.',
                style: TextStyle(color: Colors.grey[600]),
              ),

              const SizedBox(height: 24),

              // Bus Route
              _buildLabel('Bus Route'),

              TextFormField(
                controller: _routeController,
                decoration: _inputDecoration('e.g. KICT to KAED', Icons.route),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the bus route.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Departure Time
              _buildLabel('Departure Time'),

              FormField<String>(
                initialValue: _selectedTime,

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select departure time.';
                  }

                  return null;
                },

                builder: (field) {
                  return InkWell(
                    onTap: () async {
                      await _pickTime();

                      field.didChange(_selectedTime);
                    },

                    child: InputDecorator(
                      decoration: _inputDecoration(
                        'Select departure time',
                        Icons.access_time,
                      ).copyWith(errorText: field.errorText),

                      child: Text(
                        _selectedTime.isEmpty
                            ? 'Select departure time'
                            : _selectedTime,

                        style: TextStyle(
                          color: _selectedTime.isEmpty
                              ? Colors.grey
                              : Colors.black,
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 18),

              // Operating Day
              _buildLabel('Operating Day'),

              TextFormField(
                controller: _dayController,
                decoration: _inputDecoration(
                  'e.g. Mon-Fri or Sat',
                  Icons.calendar_today,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the operating day.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Bus Stop
              _buildLabel('Bus Stop'),

              TextFormField(
                controller: _stopController,
                decoration: _inputDecoration(
                  'e.g. KICT Bus Stop',
                  Icons.location_on_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the bus stop.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // Bus Type
              _buildLabel('Bus Type'),

              DropdownButtonFormField<String>(
                value: _selectedBusType,
                decoration: _inputDecoration(
                  'Select bus type',
                  Icons.directions_bus,
                ),
                items: const [
                  DropdownMenuItem(value: 'Big bus', child: Text('Big bus')),
                  DropdownMenuItem(value: 'Van', child: Text('Van')),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedBusType = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select a bus type.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saveShuttle,
                  icon: const Icon(Icons.save),
                  label: Text(isEditing ? 'Update Schedule' : 'Save Schedule'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF2563EB),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Cancel'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable label widget.
  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    );
  }

  // Reusable input decoration.
  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFF2563EB)),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
      ),
    );
  }
}
