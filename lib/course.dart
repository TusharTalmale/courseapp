class Course {
  final String title;
  final String desc;
  
  // final String  ;
  Course({required this.title, required this.desc});
}

List<Course> mockCourses = [
  Course(
    title: 'Introduction to Python Programming',
    desc:
        'Learn the fundamentals of Python, including syntax, data structures, and basic algorithms.',
  ),
  Course(
    title: 'Web Development with React',
    desc:
        'Master building dynamic user interfaces using React, component architecture, and state management.',
  ),
  Course(
    title: 'Data Science Essentials',
    desc:
        'Explore key concepts in data science, covering statistical analysis, machine learning models, and data visualization.',
  ),
  Course(
    title: 'Mobile App Development (Flutter)',
    desc:
        'Build cross-platform mobile applications for iOS and Android using the Flutter framework and Dart language.',
  ),
  Course(
    title: 'Advanced Calculus',
    desc:
        'Deep dive into multivariate calculus, differential equations, and series.',
  ),
  Course(
    title: 'Digital Marketing Strategy',
    desc:
        'Develop comprehensive strategies for SEO, social media marketing, email campaigns, and analytics.',
  ),
  Course(
    title: 'Cloud Computing with AWS',
    desc:
        'Understand the core services of Amazon Web Services (AWS) and learn how to deploy and manage scalable applications.',
  ),
  Course(
    title: 'Cybersecurity Fundamentals',
    desc:
        'An introduction to network security, cryptography, common threats, and defense mechanisms.',
  ),
  Course(
    title: 'Creative Writing Workshop',
    desc:
        'Hone your skills in fiction, poetry, and non-fiction through peer review and focused exercises.',
  ),
  Course(
    title: 'Financial Accounting I',
    desc:
        'Cover the basics of financial statements, T-accounts, and the fundamental principles of accounting.',
  ),
];
