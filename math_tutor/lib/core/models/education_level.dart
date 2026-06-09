enum EducationLevel {
  elementary('Elementary School', 'Grades 1-5'),
  middleSchool('Middle School', 'Grades 6-8'),
  highSchool('High School', 'Grades 9-12'),
  undergraduate('Undergraduate', 'University'),
  graduate('Graduate', 'Masters/PhD');

  final String label;
  final String subtitle;

  const EducationLevel(this.label, this.subtitle);
}
