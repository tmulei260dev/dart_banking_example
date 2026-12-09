

import 'bank_account.dart';

class Customer 
{
  final String id; 
  final String name; 
  final String email; 

  final List<BankAccount> _accounts = [];

  Customer   
  (
    {
      required this.id,
      required this.name, 
      required this.email,
    }
  );

  List<BankAccount> get accounts  
  {
    return List.unmodifiable(_accounts);
  }

  void addAccount(BankAccount account) 
  {
    if ( _accounts.any( (a) => a.accountNumber == account.accountNumber ) ) 
    {
      throw StateError("This customer already has this account.");
    }

    _accounts.add(account);
  }

  int get totalBalance 
  {
    int total = 0;

    for ( final account in _accounts )
    {
      total += account.balance;
    }

    return total;
  }

  void displayDetails()
  {
    print("Customer: $name");
    print("Customer ID: $id");
    print("Email: $email");
    print("Total Balance: KES $totalBalance");

    for (final account in _accounts)
    {
      print("");
      account.displayDetails();
    }

  }


}


