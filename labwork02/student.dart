import 'study_type.dart';

class Student {
  final String _name;
  int _age;
  StudyType _studyType;

  Student(this._name, this._age, this._studyType);

  String get name => _name;

  int get age => _age;
  set age(int age) => _age = age;

  StudyType get studyType => _studyType;
  set studyType(StudyType studyType) => _studyType = studyType;

  @override
  String toString() {
    return 'Student $_name is aged $_age studying ${studyType.type}';
  }
}
