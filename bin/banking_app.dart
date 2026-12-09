import 'package:banking_app/customer.dart';
import 'package:banking_app/bank_account.dart';
import 'package:banking_app/notification_service.dart'; 


void main()
{
  final customer_1 = Customer 
  (
    id: 'c001',
    name: 'Nathan Box',
    email: "nathanboxmail@gmail.com",
  );

  final savingsAccount_1 = SavingsAccount   
  (
    accountNumber: "sav001",
    notificationService: SmsNotification(),
    interestRate: 0.05,
  );

  final currentAccount_1 = CurrentAccount   
  (
    accountNumber: "cur001",
    notificationService: EmailNotification(),
    overdraftLimit: 5000,
  );

  customer_1.addAccount(savingsAccount_1);
  customer_1.addAccount(currentAccount_1);

  savingsAccount_1.deposit(30000);
  currentAccount_1.deposit(18000);

  savingsAccount_1.withdraw(3000);
  savingsAccount_1.applyInterest();

  savingsAccount_1.transferTo(currentAccount_1, 4000);

  currentAccount_1.withdraw(13000);

  print("\n*** Customer details ***");
  customer_1.displayDetails();

  print("\n*** savingsAccount_1 Transaction history: ***");
  savingsAccount_1.printTransactionHistory();

  print("\n*** currentAccount_1 Transaction history: ***");
  currentAccount_1.printTransactionHistory();

  print("\nBank Statistics:");
  print("Accounts created: ${BankAccount.accountsCreated}");


  // exception handling demo
  
  /* 
  try 
  {
    savingsAccount_1.withdraw(163750);
  } on StateError catch (e)
  {
    print("Error! Withdrawal transaction failed! ${e.message}");
  }
  */




}

