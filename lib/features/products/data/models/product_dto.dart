class ProductDto {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String? brand;
  final String sku;
  final String thumbnail;
  final List<String> images;
  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;

  const ProductDto({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    this.brand,
    required this.sku,
    required this.thumbnail,
    required this.images,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
  });

  
}
