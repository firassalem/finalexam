import 'package:hive/hive.dart';

part 'hall_model.g.dart';

@HiveType(typeId: 1)
class HallModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String imagePath;

  @HiveField(3)
  final double rating;

  @HiveField(4)
  final String date;

  @HiveField(5)
  final String time;

  @HiveField(6)
  final String location;

  @HiveField(7)
  final double price;

  @HiveField(8)
  bool isBooked;

  @HiveField(9)
  final String category;

  HallModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.rating,
    required this.date,
    required this.time,
    required this.location,
    required this.price,
    this.isBooked = false,
    required this.category,
  });

  HallModel copyWith({
    String? id,
    String? name,
    String? imagePath,
    double? rating,
    String? date,
    String? time,
    String? location,
    double? price,
    bool? isBooked,
    String? category,
  }) {
    return HallModel(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      rating: rating ?? this.rating,
      date: date ?? this.date,
      time: time ?? this.time,
      location: location ?? this.location,
      price: price ?? this.price,
      isBooked: isBooked ?? this.isBooked,
      category: category ?? this.category,
    );
  }

  @override
  String toString() => 'HallModel(id: $id, name: $name, isBooked: $isBooked)';
}

class HallsData {
  static List<HallModel> getSampleHalls() => [
        HallModel(
          id: '1',
          name: 'New Music Event on Dubai Botek for Valentine Day',
          imagePath: 'assets/images/hall_image1.jpg',
          rating: 4.5,
          date: '25.12.2020',
          time: '08:30 AM',
          location: 'Riyadh, Marash Tower',
          price: 500.0,
          category: 'HALLS CATEGORY',
        ),
        HallModel(
          id: '2',
          name: 'Dubai Botek for Valentine Day',
          imagePath: 'assets/images/hall_image2.jpg',
          rating: 3.4,
          date: '25.12.2020',
          time: '08:30 AM',
          location: 'Riyadh, Marash Tower',
          price: 500.0,
          category: 'HALLS CATEGORY',
        ),
        HallModel(
          id: '3',
          name: 'Corporate Business Summit 2024',
          imagePath: 'assets/images/hall_image1.jpg',
          rating: 4.8,
          date: '30.12.2020',
          time: '10:00 AM',
          location: 'Dubai, Business Bay',
          price: 500.0,
          category: 'HALLS CATEGORY',
        ),
        HallModel(
          id: '4',
          name: 'Tech Innovation Conference',
          imagePath: 'assets/images/hall_image2.jpg',
          rating: 4.2,
          date: '05.01.2021',
          time: '09:00 AM',
          location: 'Abu Dhabi, ADNEC',
          price: 500.0,
          category: 'HALLS CATEGORY',
        ),
        HallModel(
          id: '5',
          name: 'Art & Culture Exhibition',
          imagePath: 'assets/images/hall_image1.jpg',
          rating: 3.9,
          date: '10.01.2021',
          time: '11:00 AM',
          location: 'Sharjah, Expo Centre',
          price: 500.0,
          category: 'HALLS CATEGORY',
        ),
      ];
}
