


import 'transaction.dart';
import 'transaction_logger.dart';
import 'notification_service.dart';

abstract class BankAccount with TransactionLogger 
{
  final String accountNumber;
  final NotificationService notificationService;
  int _balance = 0;
  static const String currency = 'KES';
  static int _accountsCreated = 0;

  BankAccount
  (
    {
      required this.accountNumber,
      required this.notificationService,
    }
  )
  {
    _accountsCreated++;
  }

  static int get accountsCreated => _accountsCreated;
  int get balance => _balance;

  // abstract getters
  String get accountType;
  int get availableBalance;

  void deposit(int amount)
  {
    if(amount <= 0)
    {
      throw ArgumentError("Deposit amount must be positive.");
    }

    _credit(amount, TransactionType.deposit);
  }

  void _credit(int amount, TransactionType type)
  {
    _balance += amount;

    recordTransaction(Transaction(type: type, amount: amount));

    notificationService.send("$accountNumber credited with KES $amount.");
  }

  void withdraw(int amount)
  {
    if(amount <= 0)
    {
      throw ArgumentError("Withdrawal amount must be positive.");
    }

    if(amount > availableBalance)
    {
      throw ArgumentError("Insufficient funds.");
    }

    _balance -= amount;

    recordTransaction(Transaction(type: TransactionType.withdrawal, amount: amount),);

    notificationService.send("$accountNumber debited with KES $amount.");

  }


  void transferTo(BankAccount recipient, int amount)
  {
    if( identical(this, recipient) )
    {
      throw ArgumentError("Can't transfer to the same account that is sending.");
    }

    withdraw(amount);
    recipient.deposit(amount);

  }



  void displayDetails()
  {
    print("Account: $accountNumber");
    print("Type: $accountType");
    print("Balance: $currency $balance");
    print("Available balance: $currency $availableBalance");
  }

}



// savings account 
class SavingsAccount extends BankAccount 
{
  final double interestRate;

  SavingsAccount 
  (
    {
      required super.accountNumber,
      required super.notificationService,
      this.interestRate = 0.05,
    }
  )
  {
    if ( !interestRate.isFinite || interestRate < 0 )
    {
      throw ArgumentError("Invalid interest rate");
    }
  }

  @override 
  String get accountType => "Savings Account";

  @override  
  int get availableBalance => balance;

  void applyInterest()
  {
    int interest = (balance * interestRate).round();

    if ( interest > 0 )
    {
      _credit(interest, TransactionType.interest);
    }
  }

  @override   
  void displayDetails() 
  {
    super.displayDetails();
    print("Interest Rate: ${interestRate * 100}%");
  }

}


// current account 
class CurrentAccount extends BankAccount  
{
  final int overdraftLimit;

  CurrentAccount
  (
    {
      required super.accountNumber, 
      required super.notificationService, 
      this.overdraftLimit = 5000,
    }
  )
  {
    if( overdraftLimit < 0 ) 
    {
      throw ArgumentError("Invalid overdraft limit");
    }
  }

  @override    
  String get accountType => "Current Account";

  @override    
  int get availableBalance => balance + overdraftLimit;

  @override    
  void displayDetails() 
  {
    super.displayDetails();
    print("Overdraft Limit: ${BankAccount.currency} $overdraftLimit");
  }


}

