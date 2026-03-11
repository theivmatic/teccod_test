class OrderEntity {
  final int orderId;
  final String status;
  final String? paymentUrl;

  OrderEntity({required this.orderId, required this.status, this.paymentUrl});

  factory OrderEntity.fromJson(Map<String, dynamic> json) {
    return OrderEntity(
      orderId: json['order_id'],
      status: json['status'],
      paymentUrl: json['payment_url'],
    );
  }
}
