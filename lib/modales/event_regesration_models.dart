class Event {
  final int? id;
  final String eventTitle;
  final String description;
  final String eventDate;
  final String eventTime;
  final String location;
  final String imagePath;

  Event({
    this.id,
    required this.eventTitle,
    required this.description,
    required this.eventDate,
    required this.eventTime,
    required this.location,
    required this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'eventTitle': eventTitle,
      'description': description,
      'eventDate': eventDate,
      'eventTime': eventTime,
      'location': location,
      'imagePath': imagePath,
    };
  }

  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
      id: map['id'],
      eventTitle: map['eventTitle'],
      description: map['description'],
      eventDate: map['eventDate'],
      eventTime: map['eventTime'],
      location: map['location'],
      imagePath: map['imagePath'],
    );
  }
}
