
class Dog {
  String name;
  int age;
  Dog(this.name,this.age);
  void makesound(){
    print('woof woof');
  }
  void eat() {
    print('The animal is eating');
  }
}
class Cat {
  String name;
  int age;
  Cat(this.name,this.age);
  void eat(){
    print('The animal is eating.');
  }
  void makesound(){
    print('Meow');
  }
}
class Bird{
  String name;
  int age;
  Bird(this.name,this.age);
void eat(){
  print('The animal is eating');
}
void makesound(){
  print('tweet tweet');
}
}
void main() {
  final dog = Dog('Rex',4);
  final cat =Cat('mshmsh',2);
  final bird =Bird('tweety', 1);
  final animals =[dog,cat,bird];
  for (final animal in animals){
    if (animal is Dog){
      print(' ${animal.name}(age: ${animal.age})');
      animal.eat();
      animal.makesound();
    }
    else if (animal is Cat){
      print('${animal.name}(age: ${animal.age})');
      animal.eat();
      animal.makesound();
    } else if (animal is Bird){
      print('${animal.name}(age: ${animal.age})');
      animal.eat();
      animal.makesound();
    }
  }
}
