class Drink {
  int? id;
  String? name;
  int? qty;
  double? price;
  String? description;
  String? image;
  String? category;
  String? createdAt;
  String? updatedAt;

  Drink(
      {this.id,
      this.name,
      this.qty,
      this.price,
      this.description,
      this.image,
      this.category,
      this.createdAt,
      this.updatedAt});

  Drink.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    qty = json['qty'];
    price = (json['price'] as num).toDouble();
    description = json['description'];
    image = json['image'];
    category = json['category'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}
