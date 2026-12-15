enum OrderStatus {
  placed,
  confirmed,
  preparing,
  onTheWay,
  delivered,
}

extension OrderStatusLabel on OrderStatus {
  String get label => switch (this) {
    OrderStatus.placed => 'Order placed',
    OrderStatus.confirmed => 'Confirmed by the kitchen',
    OrderStatus.preparing => 'Being prepared',
    OrderStatus.onTheWay => 'On the way',
    OrderStatus.delivered => 'Delivered',
  };
}

class OrderLineItem {
  const OrderLineItem({
    required this.foodId,
    required this.name,
    required this.imagePath,
    required this.quantity,
    required this.unitPriceInPaisa,
  });

  final String foodId;
  final String name;
  final String? imagePath;
  final int quantity;
  final int unitPriceInPaisa;

  int get totalInPaisa => unitPriceInPaisa * quantity;
}

class OrderModel {
  const OrderModel({
    required this.id,
    required this.placedAt,
    required this.items,
    required this.recipientName,
    required this.phoneNumber,
    required this.deliveryAddress,
    required this.subtotalInPaisa,
    required this.deliveryFeeInPaisa,
    required this.discountInPaisa,
    required this.totalInPaisa,
    this.status = OrderStatus.placed,
  });

  final String id;
  final DateTime placedAt;
  final List<OrderLineItem> items;
  final String recipientName;
  final String phoneNumber;
  final String deliveryAddress;
  final int subtotalInPaisa;
  final int deliveryFeeInPaisa;
  final int discountInPaisa;
  final int totalInPaisa;
  final OrderStatus status;

  int get itemCount =>
      items.fold(0, (total, item) => total + item.quantity);

  OrderModel copyWith({OrderStatus? status}) {
    return OrderModel(
      id: id,
      placedAt: placedAt,
      items: items,
      recipientName: recipientName,
      phoneNumber: phoneNumber,
      deliveryAddress: deliveryAddress,
      subtotalInPaisa: subtotalInPaisa,
      deliveryFeeInPaisa: deliveryFeeInPaisa,
      discountInPaisa: discountInPaisa,
      totalInPaisa: totalInPaisa,
      status: status ?? this.status,
    );
  }
}
