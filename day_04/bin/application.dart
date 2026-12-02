void main() {
  Bank account = Bank();

  print('balance: ${account.balance}');

  account.deposit(100);
  print('balance after deposit(100): ${account.balance}');

  try {
    account.withdraw(1200);
    print('balance after withdraw(1200): ${account.balance}');
  } on InsufficientBalanceException catch (e) {
    print('$e');
  } finally {
    print('işlem sonu');
  }
}

class InvalidAmountException implements Exception {
  String message;

  InvalidAmountException(this.message);

  @override
  String toString() => message;
}

class InsufficientBalanceException implements Exception {
  String message;

  InsufficientBalanceException(this.message);

  @override
  String toString() => message;
}

class Bank {
  double _balance;

  Bank({this._balance = 1000});

  double get balance => _balance;

  set balance(double amount) {
    _balance = amount;
  }

  double deposit(double amount) {
    if (amount < 0) {
      throw InvalidAmountException('amount 0`dan küçük olamaz');
    }

    balance += amount;
    return balance;
  }

  bool withdraw(double amount) {
    if (amount <= 0) {
      throw InvalidAmountException('amount 0`dan küçük olamaz');
    }

    if (amount > balance) {
      throw InsufficientBalanceException('amount balancedan büyük olamaz');
    }

    _balance -= amount;
    return true;
  }
}
