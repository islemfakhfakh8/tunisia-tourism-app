import 'package:flutter/material.dart';

import '../data/places_data.dart';
import '../models/place.dart';
import '../models/trip.dart';

// Écran de création d'un nouveau voyage
class AddTripScreen extends StatefulWidget {
  const AddTripScreen({super.key});

  @override
  State<AddTripScreen> createState() => _AddTripScreenState();
}

class _AddTripScreenState extends State<AddTripScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final dateController = TextEditingController();

  Place? selectedPlace; // Destination choisie (null au départ)
  DateTime? selectedDate; // Date choisie (null au départ)

  // Ouvrir le calendrier
  Future<void> pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;

        final day = picked.day.toString().padLeft(2, '0');
        final month = picked.month.toString().padLeft(2, '0');
        dateController.text = '$day/$month/${picked.year}';
      });
    }
  }

  // Valider le formulaire puis renvoyer le voyage à l'écran précédent
  void saveTrip() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final newTrip = Trip(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      destination: selectedPlace!,
      date: selectedDate!,
      description: descriptionController.text.trim(),
    );

    Navigator.pop(context, newTrip);
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    super.dispose();
  }

  // Style commun des champs
  InputDecoration fieldDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'Nouveau voyage',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.red[700],
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Planifier un voyage',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                'Choisissez une destination et une date.',
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),

              const SizedBox(height: 25),

              // Nom du voyage (obligatoire)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: nameController,
                  decoration: fieldDecoration('Nom du voyage', Icons.luggage),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ce champ est obligatoire';
                    }
                    return null;
                  },
                ),
              ),

              // Destination (liste des lieux existants)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: DropdownButtonFormField<Place>(
                  initialValue: selectedPlace,
                  isExpanded: true,
                  decoration: fieldDecoration('Destination', Icons.place),
                  items: places.map((place) {
                    return DropdownMenuItem<Place>(
                      value: place,
                      child: Text(
                        '${place.name} (${place.region})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPlace = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Veuillez choisir une destination';
                    }
                    return null;
                  },
                ),
              ),

              // Date (lecture seule, ouvre le calendrier)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: dateController,
                  readOnly: true,
                  onTap: pickDate,
                  decoration: fieldDecoration(
                    'Date du voyage',
                    Icons.calendar_today,
                  ),
                  validator: (value) {
                    if (selectedDate == null) {
                      return 'Veuillez choisir une date';
                    }
                    return null;
                  },
                ),
              ),

              // Description (facultative: pas de validator)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextFormField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: fieldDecoration(
                    'Description (facultative)',
                    Icons.description,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: saveTrip,
                  icon: const Icon(Icons.check),
                  label: const Text(
                    'Enregistrer le voyage',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[700],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}