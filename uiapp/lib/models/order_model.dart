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

  String descriptionFor(OrderStatus currentStatus) {
    final stageDescription = switch (this) {
      OrderStatus.placed => 'The order is saved in local app memory.',
      OrderStatus.confirmed => 'The kitchen would confirm this demo order.',
      OrderStatus.preparing => 'The dishes would be prepared in this step.',
      OrderStatus.onTheWay => 'This step represents a delivery journey.',
      OrderStatus.delivered => 'The demo order journey is complete.',
    };
    if (currentStatus.index < index) {
      return 'Not simulated yet. $stageDescription';
    }
    if (currentStatus.index > index) {
      return 'Completed in the local demo preview. $stageDescription';
    }
    return 'Current simulated demo step. $stageDescription';
  }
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
    required this.deliveryCity,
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
  final String deliveryCity;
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
      deliveryCity: deliveryCity,
      subtotalInPaisa: subtotalInPaisa,
      deliveryFeeInPaisa: deliveryFeeInPaisa,
      discountInPaisa: discountInPaisa,
      totalInPaisa: totalInPaisa,
      status: status ?? this.status,
    );
  }
}
