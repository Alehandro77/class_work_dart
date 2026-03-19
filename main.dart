void main() {

    print(formatName("Шаша", "Костин"));
    print(formatName("Шаша", "Костин", "Сергеевич"));

    print(calculate(12, 4, "+"));
    print(calculate(12, 4, "-"));
    print(calculate(12, 4, "*"));
    print(calculate(12, 4, "/"));
    print(calculate(12, 0, "/"));

    List<int> numbers = [1, -2, 3, 4, -5, -6, 7, 0];
    countSigns(numbers);

    print(sumDigits(333));
    print(sumDigits(9876));
    print(sumDigits(5));

    List<int> num = [2,5,1,8,3];
    List<int> res = transformList(num, (x) => x * x);
    print("Результат $res");
}

//1
String formatName(String firstName, String lastName, [String? middleName = null]) {

    if (middleName != null) {
        return "$lastName $firstName $middleName";

    } else {
        return "$lastName $firstName";
    }
}

//2
double? calculate(double a, double b, String zn) {
    switch (zn) {
        case "+": return a + b;
        case "-": return a - b;
        case "*": return a * b;
        case "/":
            if (b == 0) {
                return null;
            }
            return a / b;
    }
}

//3
void countSigns(List<int> numbers) {
    int polozit = 0;
    int otric = 0;
    int zero = 0;

    for (int num in numbers) {
        if (num > 0) {
            polozit++;
        } else if (num < 0) {
            otric++;
        } else {
            zero++;
        }
    }

    print("Положительных: $polozit");
    print("Отрицательных: $otric");
    print("Нулевых: $zero");
}

//4
List<int> transformList(List<int> list, int Function(int) trans) {
    return list.map(trans).toList();
}

//5
int sumDigits(int n) {
    if (n < 10) {
        return n;
    }
    
    return (n % 10) + sumDigits(n ~/ 10);
}
