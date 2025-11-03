enum StudyType {
  // очное обучение
  fullTime('full time'),

  // вечернее обучение
  partTime('part time'),

  // заочное обучение
  extraMural('extra mural'),

  // дистанционное обучение
  distant('distant');

  final String type;

  const StudyType(this.type);
}
