import 'student.dart';
import 'study_type.dart';

void main() {
  Student ilham = Student('ilham', 20, StudyType.fullTime);
  Student ilnur = Student('ilnur', 25, StudyType.extraMural);

  // пример использования generic и loops
  List<Student> list = [ilham, ilnur];
  printStudents(list);

  // анонимная функция
  Function averageStudentYears = (List<Student> list) {
    int sum = 0;
    for (Student student in list) {
      sum += student.age;
    }
    return sum / list.length;
  };
  print(averageStudentYears(list));

  // использование расширения
  print(ilham.isAdult());

  // использование future
  ilham.writeMessageToStudent();
}

void printStudents<T>(List<T> list) {
  for (T item in list) {
    print(item);
  }

  for (int i = 0; i < list.length; i++) {
    print(list[i]);
  }

  int i = 0;
  while (i < list.length) {
    print(list[i++]);
  }

  i = 0;
  do {
    print(list[i++]);
  } while (i < list.length);
}

extension on Student {
  bool isAdult() => age >= 18;

  void writeMessageToStudent() {
    Future.delayed(Duration(seconds: 3), () => print("Отправка сообщения"));
    print("Проверка сообщения");
  }
}
