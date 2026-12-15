import '../../domain/entities/transaction_entity.dart';
import '../../domain/usecases/get_wallet_history_use_case.dart';
import '../../domain/usecases/withdraw_balance_use_case.dart';
import 'wallet_datasource.dart';

// @Injectable(as: WalletDatasource)
class WalletMockDatasource extends WalletDatasource {
  static const Duration _delay = Duration(milliseconds: 400);

  Map<String, dynamic> _mockTransaction(int index) {
    final isDeposit = index.isEven;
    return {
      'id': index,
      '_transaction_reason': isDeposit ? 'Wallet charge' : 'Settlement withdrawal',
      'amount': isDeposit ? '150.00' : '75.00',
      'transaction_type': isDeposit ? TransactionTypeEnum.deposit.name : TransactionTypeEnum.withdrawal.name,
      'notes': 'Mock transaction note #$index',
      'created_at': DateTime.now().subtract(Duration(days: index)).toIso8601String(),
    };
  }

  @override
  Future<Map<String, dynamic>> getWalletHistory(GetWalletHistoryParams params) async {
    await Future<void>.delayed(_delay);
    return {
      'data': List.generate(10, (index) => _mockTransaction(index + 1 + ((params.page - 1) * 10))),
      'meta': {
        'current_page': params.page,
        'per_page': 10,
        'last_page': 3,
        'total': 30,
        'to': 3,
      },
    };
  }

  @override
  Future<Map<String, dynamic>> getBalance() async {
    await Future<void>.delayed(_delay);
    return {
      'data': {'balance': 1250.75},
    };
  }

  @override
  Future<Map<String, dynamic>> withdrawBalance(WithdrawBalanceParams params) async {
    await Future<void>.delayed(_delay);
    return {
      'data': {'message': 'Withdrawal request submitted successfully'},
    };
  }

  @override
  Future<Map<String, dynamic>> charageBalance(int amount) async {
    await Future<void>.delayed(_delay);
    return {
      'data': {
        'invoice_url': 'https://example.com/invoices/mock-invoice',
        'invoiceId': 'INV-MOCK-${DateTime.now().millisecondsSinceEpoch}',
      },
    };
  }
}
