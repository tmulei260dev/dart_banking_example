

abstract interface class NotificationService  
{
  void send(String message);


}


class SmsNotification implements NotificationService 
{
  @override  
  void send(String message)
  {
    print("SMS: $message");
  }
}


class EmailNotification implements NotificationService    
{
  @override    
  void send(String message)
  {
    print("Email: $message");
  }
}












