import 'transaction.dart';

mixin TransactionLogger
{
  final List<Transaction> _transactions = [];

  List<Transaction> get transactions 
  {
    return List.unmodifiable(_transactions);
  }

  void recordTransaction(Transaction transaction)
  {
    _transactions.add(transaction);
  }

  void printTransactionHistory()
  {
    for (final transaction in _transactions)
    {
      print(transaction);
    }
  }

}


