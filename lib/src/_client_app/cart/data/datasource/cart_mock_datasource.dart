import '../../../../../core/core.dart';
import '../../domain/usecases/update_cart_delivery_fees_usecase.dart';
import '../../domain/usecases/upsert_cart_item_usecase.dart';
import '../models/api_cart_item_model.dart';
import '../models/api_cart_model.dart';
import 'cart_datasource.dart';

// @Injectable(as: CartDatasource)
class CartMockDatasource extends CartDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  final List<ApiCartItemModel> _items = [
    ApiCartItemModel(
      productId: 1,
      productName: 'Fresh Tomatoes',
      productImage: AttachmentEntity.fromNetwork(
        url: 'https://images.unsplash.com/photo-1546470427-e26264be0d16?auto=format&fit=crop&w=200&h=200&q=80',
      ),
      cartQuantity: 2,
      availableQuantity: 50,
      price: '24.00',
    ),
    ApiCartItemModel(
      productId: 2,
      productName: 'Organic Milk',
      productImage: AttachmentEntity.fromNetwork(
        url: 'https://images.unsplash.com/photo-1563636619-e9143da7973b?auto=format&fit=crop&w=200&h=200&q=80',
      ),
      cartQuantity: 1,
      availableQuantity: 20,
      price: '12.50',
    ),
  ];

  String _deliveryFees = '15.00';

  ApiCartModel _buildCart() {
    final productsTotal = _items.fold<double>(0, (sum, item) => sum + (double.tryParse(item.price ?? '0') ?? 0));
    final delivery = double.tryParse(_deliveryFees) ?? 0;
    final tax = productsTotal * 0.15;
    final total = productsTotal + delivery + tax;
    return ApiCartModel(
      id: 1,
      items: List<ApiCartItemModel>.from(_items),
      productsPrice: productsTotal.toStringAsFixed(2),
      deliveryPrice: _deliveryFees,
      totalPrice: total.toStringAsFixed(2),
      taxAmount: tax.toStringAsFixed(2),
    );
  }

  @override
  Future<ApiCartModel> getCartItems(NoParams params) async {
    await Future<void>.delayed(_delay);
    return _buildCart();
  }

  @override
  Future<ApiCartModel> upsertCartItem(AddToCartParams params) async {
    await Future<void>.delayed(_delay);
    final existingIndex = _items.indexWhere((item) => item.productId == params.productId);
    final quantity = params.quantity ?? 1;

    if (existingIndex >= 0) {
      final existing = _items[existingIndex];
      final unitPrice = (double.tryParse(existing.price ?? '0') ?? 0) / (existing.cartQuantity ?? 1);
      _items[existingIndex] = ApiCartItemModel(
        productId: existing.productId,
        productName: existing.productName,
        productImage: existing.productImage,
        cartQuantity: quantity,
        availableQuantity: existing.availableQuantity,
        price: (unitPrice * quantity).toStringAsFixed(2),
      );
    } else {
      _items.add(
        ApiCartItemModel(
          productId: params.productId,
          productName: 'Mock Product ${params.productId}',
          productImage: AttachmentEntity.fromNetwork(
            url: 'https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=200&h=200&q=80',
          ),
          cartQuantity: quantity,
          availableQuantity: 100,
          price: (10.0 * quantity).toStringAsFixed(2),
        ),
      );
    }
    return _buildCart();
  }

  @override
  Future<ApiCartModel> deleteItemFromCart(int itemId) async {
    await Future<void>.delayed(_delay);
    _items.removeWhere((item) => item.productId == itemId);
    return _buildCart();
  }

  @override
  Future<ApiCartModel> updateCartDeliveryFees(UpdateCartDeliveryFeesParams params) async {
    await Future<void>.delayed(_delay);
    _deliveryFees = params.addressId == 0 ? '15.00' : '20.00';
    return _buildCart();
  }

  @override
  Future<String> checkoutCart(NoParams params) async {
    await Future<void>.delayed(_delay);
    _items.clear();
    return 'Order placed successfully';
  }
}
