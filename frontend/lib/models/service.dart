class ServiceModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String providerName;

  ServiceModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.providerName,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    price: double.parse(json['price'].toString()),
    category: json['category'],
    providerName: json['provider_name'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'price': price,
    'category': category,
    'provider_name': providerName,
  };
}
