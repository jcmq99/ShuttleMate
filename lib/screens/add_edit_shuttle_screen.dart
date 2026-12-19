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

  // Controllers for text fields.
  late TextEditingController _routeController;
  late TextEditingController _dayController;
  late TextEditingController _stopController;

  // Stored values for time and bus type.
  String _selectedTime = '';
  String? _selectedBusType;

  // List of mahallah names for validation.
  static const mahallahNames = [
    'Ruqayyah',
    'Salahuddin',
    'Asma',
    'Halimah',
    'Maryam',
    'Asiah',
    'Hafsah',
    'Aminah',
    'Nusaibah',
    'Sumayyah',
    'Uthman',
    'Farouq',
    'Ali',
    'Siddiq',
    'Bilal',
    'Zubair',
    'Safiyyah',
  ];

  // List of kulliyyah names for validation.
  static const kulliyyahNames = [
    'KICT',
    'KAED',
    'KOE',
    'KOED',
    'AIKOL',
    'IRKHS',
    'KENMS',
  ];

  @override
  void initState() {
    super.initState();

    _routeController = TextEditingController(text: widget.shuttle?.route ?? '');

    _dayController = TextEditingController(text: widget.shuttle?.day ?? '');

    _stopController = TextEditingController(text: widget.shuttle?.stop ?? '');

    _selectedTime = widget.shuttle?.time ?? '';
    _selectedBusType = widget.shuttle?.busType;
  }

  // Dispose controllers to free resources.
  @override
  void dispose() {
    _routeController.dispose();
    _dayController.dispose();
    _stopController.dispose();
    super.dispose();
  }

  // Open time picker.
  Future<void> _pickTime() async {
    TimeOfDay initialTime = TimeOfDay.now(); //initial time is current time

    //if there is a previously selected time, parse it and set it as the initial time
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

    // If a time was picked, update the selected time.
    if (pickedTime != null) {
      setState(() {
        _selectedTime =
            '${pickedTime.hour.toString().padLeft(2, '0')}:'
            '${pickedTime.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  // validate form and save shuttle data.
  void _saveShuttle() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Create a new Shuttle object with the entered data.
    final shuttle = Shuttle(
      route: _routeController.text.trim(),
      time: _selectedTime,
      day: _dayController.text.trim(),
      stop: _stopController.text.trim(),
      busType: _selectedBusType!,
    );

    Navigator.pop(context, shuttle);
  }

  // Build the UI for the Add/Edit Shuttle screen.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isEditing = widget.shuttle != null; // Determine if we are editing an existing shuttle or adding a new one.

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Shuttle' : 'Add Shuttle')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),

              // Header
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: colors.secondaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.directions_bus,
                        size: 40,
                        color: colors.onSecondaryContainer,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      isEditing ? 'Update Schedule' : 'New Schedule',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      isEditing
                          ? 'Update the shuttle schedule details.'
                          : 'Enter the details of the new shuttle schedule.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Route information section
              _buildSection(
                context: context,
                title: 'Route Information',
                icon: Icons.route,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel(context, 'Bus Route'),

                    TextFormField(
                      controller: _routeController,
                      decoration: _inputDecoration(
                        context,
                        'e.g. KICT - KAED',
                        Icons.route,
                      ),

                      // check whether the route is empty or not and validate the route format.
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the bus route.';
                        }

                        // Split the route into two parts and validate them.
                        final parts = value.split('-');

                        if (parts.length != 2 ||
                            parts.any((part) => part.trim().isEmpty)) {
                          return 'Please enter a valid route (e.g. KICT - KAED).';
                        }

                        // convert both parts to lowercase for comparison and check if they are valid Mahallah or Kulliyyah names.
                        final first = parts[0].trim().toLowerCase();
                        final second = parts[1].trim().toLowerCase();

                        // Check if the first and second parts are valid Mahallah or Kulliyyah names.
                        bool isMahallah(String name) {
                          return mahallahNames.any(
                            (item) => item.toLowerCase() == name,
                          );
                        }

                        bool isKulliyyah(String name) {
                          return kulliyyahNames.any(
                            (item) => item.toLowerCase() == name,
                          );
                        }

                        final isValidRoute =
                            (isMahallah(first) && isKulliyyah(second)) ||
                            (isKulliyyah(first) && isMahallah(second)) ||
                            (isKulliyyah(first) && isKulliyyah(second));

                        if (!isValidRoute) {
                          return 'Please enter valid Mahallah or Kulliyyah names.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    _buildLabel(context, 'Operating Day'),

                    TextFormField(
                      controller: _dayController,
                      decoration: _inputDecoration(
                        context,
                        'e.g. Friday',
                        Icons.calendar_today,
                      ),

                      // Validate the operating day input.
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the operating day.';
                        }

                        // list of valid days for validation.
                        const days = [
                          'monday',
                          'tuesday',
                          'wednesday',
                          'thursday',
                          'friday',
                          'saturday',
                          'sunday',
                        ];

                        final input = value.trim().toLowerCase();

                        // acceptable inputs: "daily", "every day"
                        if (input == 'daily' || input == 'every day') {
                          return null;
                        }

                        // Check if the input is a single valid day.
                        if (days.contains(input)) {
                          return null;
                        }

                        // Check if the input is a valid range of days (e.g., "Monday - Friday").
                        final range = input.split('-');

                        if (range.length == 2 &&
                            days.contains(range[0].trim()) &&
                            days.contains(range[1].trim())) {
                          return null;
                        }

                        // Check if the input is a valid list of days (e.g., Monday, Wednesday, Friday).
                        final selectedDays = input
                            .split(RegExp(r'[,/]+'))
                            .map((day) => day.trim())
                            .toList();

                        if (selectedDays.every((day) => days.contains(day))) {
                          return null;
                        }

                        return 'Please enter a valid operating day.';
                      },
                    ),

                    const SizedBox(height: 18),

                    _buildLabel(context, 'Departure Time'),

                    // Time picker field for selecting departure time.
                    FormField<String>(
                      initialValue: _selectedTime,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select departure time.';
                        }
                        return null;
                      },
                      builder: (field) {
                        // open time picker when the field is tapped and update the selected time.
                        return InkWell(
                          onTap: () async {
                            await _pickTime();
                            field.didChange(_selectedTime);
                          },
                          child: InputDecorator(
                            decoration: _inputDecoration(
                              context,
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
                                    : colors.onSurface,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Bus information section
              _buildSection(
                context: context,
                title: 'Bus Information',
                icon: Icons.directions_bus,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel(context, 'Bus Stop'),

                    TextFormField(
                      controller: _stopController,
                      decoration: _inputDecoration(
                        context,
                        'e.g. KICT Bus Stop',
                        Icons.location_on_outlined,
                      ),

                      // check whether the bus stop is empty or not
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the bus stop.';
                        }

                        final stop = value.trim().toLowerCase();

                        // Combine Mahallah and Kulliyyah names for validation.
                        final validLocations = [
                          ...mahallahNames,
                          ...kulliyyahNames,
                        ];

                        // accept locations with or without "bus stop" e.g., "KICT" or "KICT bus stop" (case-insensitive)
                        final isValid = validLocations.any(
                          (name) =>
                              stop == name.toLowerCase() ||
                              stop == '${name.toLowerCase()} bus stop',
                        );

                        if (!isValid) {
                          return 'Please enter a recognised Mahallah or Kulliyyah.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    _buildLabel(context, 'Bus Type'),

                    // Dropdown for selecting bus type.
                    DropdownButtonFormField<String>(
                      initialValue: _selectedBusType,
                      decoration: _inputDecoration(
                        context,
                        'Select bus type',
                        Icons.directions_bus,
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Big Bus',
                          child: Text('Big Bus'),
                        ),
                        DropdownMenuItem(value: 'Van', child: Text('Van')),
                      ],

                      // Update the selected bus type when changed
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
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Save button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saveShuttle,
                  icon: const Icon(Icons.save),
                  label: Text(isEditing ? 'Update Schedule' : 'Save Schedule'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Cancel button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text('Cancel'),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable section card.
  Widget _buildSection({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: colors.onSurfaceVariant, size: 23),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            child,
          ],
        ),
      ),
    );
  }

  // Reusable field label.
  Widget _buildLabel(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }

  // Reusable input decoration.
  InputDecoration _inputDecoration(
    BuildContext context,
    String hint,
    IconData icon,
  ) {
    final colors = Theme.of(context).colorScheme;

    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: colors.primary),
      filled: true,
      fillColor: colors.surfaceContainerHighest.withValues(alpha: 0.35),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colors.primary, width: 1.5),
      ),
    );
  }
}
