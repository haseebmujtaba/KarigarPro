class Booking {
  final int id;
  final String serviceTitle;
  final String status;
  final String bookingDate;
  final String? customerName;

  Booking({
    required this.id,
    required this.serviceTitle,
    required this.status,
    required this.bookingDate,
    this.customerName,
  });

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
    id: json['id'],
    serviceTitle: json['title'] ?? '',
    status: json['status'],
    bookingDate: json['booking_date'] ?? '',
    customerName: json['customer_name'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': serviceTitle,
    'status': status,
    'booking_date': bookingDate,
    'customer_name': customerName,
  };
}
