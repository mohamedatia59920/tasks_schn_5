class BankAccount  {
  String _accountHolder;
  String _accountNumber;
  double _balance;
  BankAccount(this._accountHolder, this._accountNumber, double balance)
:_balance =balance >= 0 ? balance : 0;
String get accountHolder => _accountHolder;
String get accountNumber => _accountNumber;
  double get balance => _balance;
set accountHolder (String newName){
  _accountHolder =newName;
}
void deposit(double amount) {
  if (amount > 0) {
    _balance += amount;
  }
}
  void withdraw(double amount){
    if (amount > 0 && amount <= _balance){
      _balance -=amount;
    }
  }
}
void main(){
  BankAccount account =BankAccount('mohamed', '12345', 1000);
  print(account.accountHolder);
  print(account.accountNumber);
  print(account.balance);
  account .deposit(500);
  print(account.balance);
  account.withdraw(300);
  print(account.balance);
  account.withdraw(-500);
  print(account.balance);
  account.deposit(-500);
  print(account.balance);
  account.withdraw(5000);
  print(account.balance);
}



