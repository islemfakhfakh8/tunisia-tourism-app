
import 'package:flutter/material.dart';
import '../data/places_data.dart';
import '../models/place.dart';
import '../widgets/category_chip.dart';
import '../widgets/place_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';
  PlaceCategory? selectedCategory;
  String? selectedRegion;
  bool showFavoritesOnly = false;

  final Color primaryColor = const Color(0xFFE85D4A);
  final Color backgroundColor = const Color(0xFFF8F7F4);

  List<String> get availableRegions {
    return places.map((place) => place.region).toSet().toList()..sort();
  }

  List<Place> get filteredPlaces {
    return places.where((place) {
      final matchesSearch =
          place.name.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesCategory =
          selectedCategory == null || place.category == selectedCategory;

      final matchesRegion =
          selectedRegion == null || place.region == selectedRegion;

      final matchesFavorites =
          !showFavoritesOnly || place.isFavorite;

      return matchesSearch &&
          matchesCategory &&
          matchesRegion &&
          matchesFavorites;
    }).toList();
  }

  String categoryName(PlaceCategory category) {
    switch (category) {
      case PlaceCategory.history:
        return 'Histoire';
      case PlaceCategory.beach:
        return 'Plage';
      case PlaceCategory.desert:
        return 'Désert';
      case PlaceCategory.nature:
        return 'Nature';
      case PlaceCategory.medina:
        return 'Médina';
    }
  }

  IconData categoryIcon(PlaceCategory category) {
    switch (category) {
      case PlaceCategory.history:
        return Icons.account_balance;
      case PlaceCategory.beach:
        return Icons.beach_access;
      case PlaceCategory.desert:
        return Icons.landscape;
      case PlaceCategory.nature:
        return Icons.park;
      case PlaceCategory.medina:
        return Icons.location_city;
    }
  }

  // Choisir une catégorie
  void selectCategory(PlaceCategory? category) {
    setState(() {
      selectedCategory = category;
    });
  }

  // Ajouter ou retirer un favori
  void toggleFavorite(Place place) {
    setState(() {
      place.isFavorite = !place.isFavorite;
    });
  }

  // Ouvrir les détails, puis actualiser l'accueil au retour
  Future<void> openDetails(Place place) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(place: place),
      ),
    );

    if (!mounted) return;
    setState(() {});
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 25),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.explore,
                        color: Colors.white,
                        size: 30,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Découvre Tunisie',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            showFavoritesOnly = !showFavoritesOnly;
                          });
                        },
                        icon: Icon(
                          showFavoritesOnly
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.white,
                          size: 27,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Explore la beauté de la Tunisie 🇹🇳',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Découvre des endroits magnifiques et crée tes souvenirs.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // SEARCH BAR
                  TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Rechercher une destination...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                searchController.clear();
                                setState(() {
                                  searchQuery = '';
                                });
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // CONTENT
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 20,
                ),
                children: [
                  // CATEGORIES
                  const Text(
                    'Explorer par catégorie',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        CategoryChip(
                          label: 'Tout',
                          icon: Icons.apps,
                          isSelected: selectedCategory == null,
                          onSelected: () => selectCategory(null),
                        ),
                        ...PlaceCategory.values.map(
                          (category) => CategoryChip(
                            label: categoryName(category),
                            icon: categoryIcon(category),
                            isSelected: selectedCategory == category,
                            onSelected: () => selectCategory(category),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // REGIONS
                  const Text(
                    'Choisir une région',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        regionChip(null, 'Toutes'),
                        ...availableRegions.map(
                          (region) => regionChip(region, region),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // DESTINATIONS TITLE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Destinations à découvrir',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${filteredPlaces.length} lieux',
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // PLACES LIST
                  if (filteredPlaces.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 55,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Aucune destination trouvée',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...filteredPlaces.map(
                      (place) => PlaceCard(
                        place: place,
                        categoryLabel: categoryName(place.category),
                        onTap: () => openDetails(place),
                        onFavoritePressed: () => toggleFavorite(place),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // REGION CHIP
  Widget regionChip(String? region, String title) {
    final isSelected = selectedRegion == region;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        selected: isSelected,
        onSelected: (_) {
          setState(() {
            selectedRegion = region;
          });
        },
        label: Text(title),
        selectedColor: const Color(0xFFFFE2DC),
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? primaryColor : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? primaryColor : Colors.grey.shade200,
          ),
        ),
      ),
    );
  }
}
