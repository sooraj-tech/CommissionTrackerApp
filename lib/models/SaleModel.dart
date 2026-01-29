import 'AgentModel.dart';
import 'ProductModel.dart';

class Sale {
  final Agent agent;
  final Product product;
  final int quantity;
  final double unitPrice;

  Sale({
    required this.agent,
    required this.product,
    required this.quantity,
    required this.unitPrice,
  });

  double get commission =>
      quantity * unitPrice * (product.commissionRate / 100);
}
