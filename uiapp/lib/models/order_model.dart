enum OrderStatus {
  placed,
  confirmed,
  preparing,
  onTheWay,
  delivered,
}

class OrderLineItem {
  const OrderLineItem({
    required this.name,
    required this.imagePath,
    required this.quantity,
    required this.unitPriceInCents,
  });

  final String name;
  final String? imagePath;
  final int quantity;
  final int unitPriceInCents;

  int get totalInCents => unitPriceInCents * quantity;
}

class OrderModel {
  const OrderModel({
    required this.id,
    required this.placedAt,
    required this.items,
    required this.totalInCents,
    this.status = OrderStatus.placed,
  });

  final String id;
  final DateTime placedAt;
  final List<OrderLineItem> items;
  final int totalInCents;
  final OrderStatus status;

  int get itemCount =>
      items.fold(0, (total, item) => total + item.quantity);
}
