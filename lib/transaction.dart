
enum TransactionType {
  deposit,
  withdrawal,
  interest,
}

final class Transaction 
{
  final TransactionType type;
  final int amount;
  final DateTime timestamp;

  Transaction(
  {
    required this.type,
    required this.amount,
  }) : timestamp = DateTime.now();

  @override
  String toString()
  {
    return '$timestamp | ${type.name} | KES $amount';
  }
 
}




