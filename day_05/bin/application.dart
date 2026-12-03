abstract class BankAccount implements Transferable {
  String _owner;
  int _accountNumber;
  double _balance;

  BankAccount(this._owner, this._accountNumber, this._balance);

  BankAccount.zeroBalance(this._owner, this._accountNumber) : _balance = 0;
  BankAccount.premium(this._owner, this._accountNumber) : _balance = 10000;

  void deposit(double amount) {
    if (amount < 0) {
      throw Exception('amount 0`dan küçük olamaz');
    }

    _balance += amount;
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      throw Exception('amount 0`dan küçük olamaz');
    }

    if (amount > _balance) {
      throw Exception('amount balancedan büyük olamaz');
    }

    _balance -= amount;
  }

  double get balance => _balance;

  void displayAccountType() {
    print("Standard Account");
  }

  double calculateMonthlyFee();

  @override
  String toString() {
    // TODO: implement toString
    return 'Account(number: $_accountNumber, name: $_owner, balance: $_balance)';
  }

  @override
  void transfer(BankAccount target, double amount) {
    // TODO: implement transfer
    if (amount <= 0) {
      throw Exception('Transfer tutarı pozitif olmalı');
    }

    if (amount > balance) {
      throw Exception('Yetersiz bakiye');
    }

    withdraw(amount);
    target.deposit(amount);
  }
}

abstract class Transferable {
  void transfer(BankAccount target, double amount);
}

class SavingsAccount extends BankAccount {
  double _interestRate;

  SavingsAccount(
    super._owner,
    super._accountNumber,
    super._balance,
    this._interestRate,
  );

  // SavingsAccount(
  //   String owner,
  //   int accountNumber,
  //   double balance,
  //   this._interestRate,
  // ) : super(owner, accountNumber, balance);

  SavingsAccount.premium(
    String owner,
    int accountNumber,
    double balance,
    this._interestRate,
  ) : super(owner, accountNumber, balance);

  void calculateInterest() {}

  double get interestRate => _interestRate;

  @override
  calculateMonthlyFee() {
    return 0;
  }

  @override
  void displayAccountType() {
    // TODO: implement displayAccountType
    print('saving account');
  }
}

class BusinessAccount extends BankAccount {
  String companyName;
  double _creditLimit;

  BusinessAccount(
    super._owner,
    super._accountNumber,
    super._balance,
    this.companyName,
    this._creditLimit,
  );

  BusinessAccount.premium(
    String owner,
    int accountNumber,
    double balance,
    this.companyName,
    this._creditLimit,
  ) : super(owner, accountNumber, balance);

  @override
  calculateMonthlyFee() {
    return 100;
  }

  @override
  void displayAccountType() {
    // TODO: implement displayAccountType
    print('business account');
  }
}

void main() {
  SavingsAccount account = SavingsAccount('Ferhat', 1001, 100, 0.1);
  BusinessAccount account2 = BusinessAccount.premium(
    'Serhat',
    1002,
    1000,
    'abc',
    100,
  );

  var saving = SavingsAccount('serhat', 1001, 5000, 0.05);
  var business = BusinessAccount('ferhat', 1002, 500000, 'abc', 50000);

  saving.displayAccountType();
  business.displayAccountType();
  try {
    account.deposit(500);
    account.withdraw(200);
    account.withdraw(2000);
  } catch (e) {
    print(e);
  }

  print(account);
}
