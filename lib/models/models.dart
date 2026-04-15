/// 景点数据模型
class Attraction {
  final String id;
  final String name;
  final String category;
  final double rating;
  final String ticketPrice;
  final String openHours;
  final String address;
  final String duration;
  final String description;
  final List<String> highlights;
  final List<String> tips;
  final String image;
  final double? lat;
  final double? lng;

  const Attraction({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.ticketPrice,
    required this.openHours,
    required this.address,
    required this.duration,
    required this.description,
    required this.highlights,
    required this.tips,
    required this.image,
    this.lat,
    this.lng,
  });
}

/// 美食数据模型
class FoodItem {
  final String id;
  final String name;
  final String category;
  final String description;
  final String price;
  final String whereToEat;
  final String image;

  const FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.whereToEat,
    required this.image,
  });
}

/// 行程单日数据模型
class ItineraryDay {
  final String title;
  final Activity morning;
  final Activity afternoon;
  final Activity evening;

  const ItineraryDay({
    required this.title,
    required this.morning,
    required this.afternoon,
    required this.evening,
  });
}

class Activity {
  final String time;
  final String activity;
  final String spot;

  const Activity({
    required this.time,
    required this.activity,
    required this.spot,
  });
}

/// 行程数据模型
class Itinerary {
  final String id;
  final String title;
  final String description;
  final List<ItineraryDay> days;

  const Itinerary({
    required this.id,
    required this.title,
    required this.description,
    required this.days,
  });
}

/// 朝代时间线数据模型
class DynastyEvent {
  final String dynasty;
  final int startYear;
  final int endYear;
  final String description;

  const DynastyEvent({
    required this.dynasty,
    required this.startYear,
    required this.endYear,
    required this.description,
  });
}
