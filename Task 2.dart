abstract class Animal {
  String name;

  Animal(this.name);

  void makeSound();

  void displayInfo() {
    print("Animal: $name");
  }
}

class Lion extends Animal {
  Lion(String name) : super(name);

  @override
  void makeSound() {
    print("$name says: Roar!");
  }
}

class Elephant extends Animal {
  Elephant(String name) : super(name);

  @override
  void makeSound() {
    print("$name says: Trumpet!");
  }
}

class ZooKeeper {
  String keeperName;
  final List<Animal> _animals = [];

  ZooKeeper(this.keeperName);

  void addAnimal(Animal animal) {
    _animals.add(animal);
  }

  void showAnimals() {
    print("ZooKeeper: $keeperName");
    if (_animals.isEmpty) {
      print("No animals yet.");
    }
    for (var a in _animals) {
      a.displayInfo();
      a.makeSound();
    }
  }
}

void main() {
  var keeper = ZooKeeper("Ahmed");

  var lion = Lion("Simba");
  var elephant = Elephant("Dumbo");

  keeper.addAnimal(lion);
  keeper.addAnimal(elephant);

  keeper.showAnimals();
}
