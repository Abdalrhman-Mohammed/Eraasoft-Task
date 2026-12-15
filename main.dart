void main() {
  print("Task 1");
  List<String>? students;
  students = ["ahmed", "abdo", "mohamed", "afsha", "zian"];
  students?.add("shadow");
  students?.remove("ahmed");
  print("the number of student is ${students.length}");
  print("the first student is name ${students?[0] ?? 'list the null'}");
  ////////// OR
  print("the first student is name ${students?.first ?? 'list the null'}");
  students = null;
  print("the number of student is ${students?.length ?? 0}");
  print("the first student is name ${students?.first ?? 'list the null'}");

  print("Task 2");
  Set<int>? numbers;
  numbers = {10, 20, 30, 10, 40, 20};
  print("the print Uniqe number = $numbers");
  bool checkNumber = numbers?.contains(30) ?? false;
  print("Dose 30 exist ? $checkNumber");
  numbers?.remove(20) ?? "not exist .";
  print("after remove 20 . $numbers");
  numbers = null;
  checkNumber = numbers?.contains(30) ?? false;
  print("Dose 30 exist ? $checkNumber");
  numbers?.remove(20) ?? "not exist .";
  //or
  print(numbers?.remove(20) ?? "not exist .");
  print("after remove 20 . $numbers");

  print("Task 3");
  Map<String, double>? products;
  products = {'mouse': 150.0, "phone": 10000.0, 'laptop': 20000.0};
  print('name of all products ${products?.keys}');
  double priceOneProduct = products?['laptop'] ?? 0.0;
  print("the price of one product : $priceOneProduct");
  double notProduct = products?['computer'] ?? 0.0;
  print("not exist : $notProduct");
  products = null;
  priceOneProduct = products?['laptop'] ?? 0.0;
  print("the price of one product : $priceOneProduct");
  notProduct = products?['computer'] ?? 0.0;
  print("not exist : $notProduct");

  print("Task 4");
  greetUser('Ahmed');
  greetUser("Abdo");
  greetUser(null);

  print("Task 5");
  calculateAge(2004);
  calculateAge(1990);
  calculateAge(null);
  // OR
  int age1 = calculateAgeOther(2004);
  int age2 = calculateAgeOther(1990);
  int age3 = calculateAgeOther(null);
  print("Age you : $age1");
  print("Age you : $age2");
  print("Age you : $age3");
}

void greetUser(String? name) {
  if (name != null && name != name.isNotEmpty) {
    print('hello $name ! how are you ?');
  } else {
    print("hello Gust ! how are you ?");
  }
}

void calculateAge(int? birthday) {
  const int currentYear = 2026;
  int age;
  if (birthday != null) {
    age = currentYear - birthday;
    print("Age you is : $age");
  } else {
    print("the  feild : 0 ");
  }
}

///OR
int calculateAgeOther(int? birthday) {
  const int currentYear = 2026;
  if (birthday != null) {
    return currentYear - birthday;
  } else {
    return 0;
  }
}
