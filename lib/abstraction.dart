abstract class MakeAdrink {
  String drinkType;
  MakeAdrink(this.drinkType);
  void prepareAdrink();
  void checkTheDrinkType();
}

class Coffee implements MakeAdrink {
  @override
  String drinkType;
  Coffee(this.drinkType);
  @override
  void prepareAdrink() {
    print("make a coffee");
  }

  @override
  void checkTheDrinkType() {
    if (drinkType == "coffee") {
      print("your dirnk is coffee");
    }
  }
}

class Tea implements MakeAdrink {
  int sugar;
  @override
  String drinkType;
  Tea(this.drinkType, this.sugar);
  @override
  void prepareAdrink() {
    print("make a tea with $sugar sugar");
  }

  @override
  void checkTheDrinkType() {
    if (drinkType == "coffee") {
      print("your dirnk is coffee");
    } else {
      print("your dirnk is Tea");
    }
  }

  @override
  String toString() {
    return "{Tea(sugar:$sugar, drinkType:$drinkType)}";
  }
}
