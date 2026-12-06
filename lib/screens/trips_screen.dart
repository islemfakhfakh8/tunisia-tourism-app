import 'package:flutter/material.dart';

import '../data/trips_data.dart';
import '../models/trip.dart';
import '../widgets/trip_card.dart';
import 'add_trip_screen.dart';
import 'trip_detail_screen.dart';

// Écran listant les voyages planifiés
class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  // Ouvrir le formulaire et récupérer le voyage créé
  Future<void> openAddTrip() async {
    final newTrip = await Navigator.push<Trip>(
      context,
      MaterialPageRoute(builder: (context) => const AddTripScreen()),
    );

    // null = l'utilisateur a quitté sans enregistrer
    if (newTrip != null) {
      setState(() {
        trips.add(newTrip);
      });
    }
  }

  // Ouvrir les détails; si l'écran renvoie true, supprimer le voyage
  Future<void> openDetail(Trip trip) async {
    final shouldDelete = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => TripDetailScreen(trip: trip),
      ),
    );

    if (shouldDelete == true) {
      deleteTrip(trip);
    }
  }

  // Supprimer un voyage de la liste
  void deleteTrip(Trip trip) {
    setState(() {
      trips.remove(trip);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${trip.name} supprimé'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'Mes Voyages ✈️',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.red[700],
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: trips.isEmpty
          // Aucun voyage
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.luggage, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 15),
                  const Text(
                    'Aucun voyage planifié',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Appuyez sur + pour créer votre premier voyage.',
                    style: TextStyle(fontSize: 15, color: Colors.grey[600]),
                  ),
                ],
              ),
            )

          // Liste des voyages
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: trips.length,
              itemBuilder: (context, index) {
                final trip = trips[index];

                return TripCard(
                  trip: trip,
                  onTap: () => openDetail(trip),
                  onDelete: () => deleteTrip(trip),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: openAddTrip,
        backgroundColor: Colors.red[700],
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nouveau voyage'),
      ),
    );
  }
}