import '../models/AgentModel.dart';
import '../models/ProductModel.dart';
import '../models/SaleModel.dart';

final List<Agent> agents = [
  Agent(
    id: 'a1',
    name: 'Alice Johnson',
    level: 'Junior',
    email: 'alice@example.com',
  ),
  Agent(
    id: 'a2',
    name: 'Bob Smith',
    level: 'Senior',
    email: 'bob@example.com',
  ),
];

final List<Product> products = [
  Product(
    id: 'p1',
    name: 'Laptop',
    category: 'Electronics',
    basePrice: 1000,
    commissionRate: 5,
  ),
  Product(
    id: 'p2',
    name: 'T-Shirt',
    category: 'Clothing',
    basePrice: 50,
    commissionRate: 8,
  ),
];

final List<Sale> sales = [];