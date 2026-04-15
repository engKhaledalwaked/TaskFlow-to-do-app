import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

part 'category.g.dart';

@HiveType(typeId: 1)
class Category extends HiveObject {
  Category({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.iconCodePoint,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int colorValue;

  @HiveField(3)
  int iconCodePoint;

  Color get color => Color(colorValue);

  /// Get icon from predefined map to support tree-shaking
  IconData get icon => _iconMap[iconCodePoint] ?? Icons.category;

  /// Static map of allowed icons for tree-shaking support
  static final Map<int, IconData> _iconMap = {
    // Work & Productivity
    Icons.work.codePoint: Icons.work,
    Icons.business.codePoint: Icons.business,
    Icons.business_center.codePoint: Icons.business_center,
    Icons.schedule.codePoint: Icons.schedule,
    Icons.task_alt.codePoint: Icons.task_alt,
    Icons.assignment.codePoint: Icons.assignment,

    // Personal & Social
    Icons.person.codePoint: Icons.person,
    Icons.people.codePoint: Icons.people,
    Icons.family_restroom.codePoint: Icons.family_restroom,
    Icons.celebration.codePoint: Icons.celebration,
    Icons.cake.codePoint: Icons.cake,

    // Shopping & Finance
    Icons.shopping_cart.codePoint: Icons.shopping_cart,
    Icons.shopping_bag.codePoint: Icons.shopping_bag,
    Icons.store.codePoint: Icons.store,
    Icons.payments.codePoint: Icons.payments,
    Icons.savings.codePoint: Icons.savings,
    Icons.account_balance.codePoint: Icons.account_balance,

    // Health & Fitness
    Icons.favorite.codePoint: Icons.favorite,
    Icons.fitness_center.codePoint: Icons.fitness_center,
    Icons.local_hospital.codePoint: Icons.local_hospital,
    Icons.medical_services.codePoint: Icons.medical_services,
    Icons.spa.codePoint: Icons.spa,
    Icons.self_improvement.codePoint: Icons.self_improvement,

    // Education & Learning
    Icons.school.codePoint: Icons.school,
    Icons.menu_book.codePoint: Icons.menu_book,
    Icons.science.codePoint: Icons.science,
    Icons.psychology.codePoint: Icons.psychology,
    Icons.lightbulb.codePoint: Icons.lightbulb,

    // Home & Living
    Icons.home.codePoint: Icons.home,
    Icons.bed.codePoint: Icons.bed,
    Icons.kitchen.codePoint: Icons.kitchen,
    Icons.cleaning_services.codePoint: Icons.cleaning_services,
    Icons.yard.codePoint: Icons.yard,

    // Food & Dining
    Icons.restaurant.codePoint: Icons.restaurant,
    Icons.local_cafe.codePoint: Icons.local_cafe,
    Icons.fastfood.codePoint: Icons.fastfood,
    Icons.local_pizza.codePoint: Icons.local_pizza,

    // Travel & Transport
    Icons.flight.codePoint: Icons.flight,
    Icons.directions_car.codePoint: Icons.directions_car,
    Icons.train.codePoint: Icons.train,
    Icons.beach_access.codePoint: Icons.beach_access,
    Icons.luggage.codePoint: Icons.luggage,
    Icons.explore.codePoint: Icons.explore,

    // Entertainment & Hobbies
    Icons.movie.codePoint: Icons.movie,
    Icons.music_note.codePoint: Icons.music_note,
    Icons.headphones.codePoint: Icons.headphones,
    Icons.sports_soccer.codePoint: Icons.sports_soccer,
    Icons.sports_basketball.codePoint: Icons.sports_basketball,
    Icons.videogame_asset.codePoint: Icons.videogame_asset,
    Icons.palette.codePoint: Icons.palette,
    Icons.camera_alt.codePoint: Icons.camera_alt,

    // Technology
    Icons.computer.codePoint: Icons.computer,
    Icons.phone_android.codePoint: Icons.phone_android,
    Icons.code.codePoint: Icons.code,
    Icons.wifi.codePoint: Icons.wifi,

    // Nature & Pets
    Icons.pets.codePoint: Icons.pets,
    Icons.park.codePoint: Icons.park,
    Icons.eco.codePoint: Icons.eco,
    Icons.nature.codePoint: Icons.nature,

    // Other
    Icons.star.codePoint: Icons.star,
    Icons.bolt.codePoint: Icons.bolt,
    Icons.emoji_events.codePoint: Icons.emoji_events,
    Icons.bookmark.codePoint: Icons.bookmark,
    Icons.notifications.codePoint: Icons.notifications,
    Icons.build.codePoint: Icons.build,
    Icons.handyman.codePoint: Icons.handyman,
    Icons.volunteer_activism.codePoint: Icons.volunteer_activism,
  };

  /// Get list of available icons for picker
  static List<IconData> get availableIcons => _iconMap.values.toList();

  factory Category.create({
    required String name,
    required Color color,
    required IconData icon,
  }) => Category(
    id: const Uuid().v1(),
    name: name,
    colorValue: color.value,
    iconCodePoint: icon.codePoint,
  );

  static List<Category> defaultCategories = [
    Category.create(name: 'Work', color: Colors.blue, icon: Icons.work),
    Category.create(name: 'Personal', color: Colors.green, icon: Icons.person),
    Category.create(
      name: 'Shopping',
      color: Colors.orange,
      icon: Icons.shopping_cart,
    ),
    Category.create(name: 'Health', color: Colors.red, icon: Icons.favorite),
    Category.create(
      name: 'Education',
      color: Colors.purple,
      icon: Icons.school,
    ),
  ];
}
