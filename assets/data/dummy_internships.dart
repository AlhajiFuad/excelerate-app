import '../../lib/models/internship_model.dart';

final List<Internship> dummyInternships = [
  Internship(
    title: 'Mobile App Development with Flutter Virtual Internship',
    role: 'Mobile App Engineering Intern',
    description:
        'Learn Flutter development by building real-world mobile applications and improving your mobile engineering skills.',
    scholarship: '\$1000',
    duration: '4 Weeks',
    skills: const ['Flutter', 'Dart', 'Firebase', 'Mobile Development'],
    supportedBy: 'Excelerate',
    rewards: 'Certificate + Internship Experience',
    applicationDeadline: DateTime.now().add(const Duration(days: 3)),
    startDate: DateTime.now().add(const Duration(days: 10)),
  ),
  Internship(
    title: 'Prompt Engineering Research and Integration Remote Internship',
    role: 'Prompt Engineering Research Intern',
    description:
        'Explore AI prompting techniques and learn how to design effective prompts for AI systems.',
    scholarship: '\$800',
    duration: '6 Weeks',
    skills: const ['AI', 'Prompt Engineering', 'Research'],
    supportedBy: 'Excelerate',
    rewards: 'Certificate + AI Project Experience',
    applicationDeadline: DateTime.now().add(const Duration(days: 8)),
    startDate: DateTime.now().add(const Duration(days: 15)),
  ),
  Internship(
    title: 'Data Visualization Trainee Early Remote Internship',
    role: 'Data Analyst Intern',
    description:
        'Create meaningful visualizations and learn how to communicate insights using data.',
    scholarship: '\$900',
    duration: '5 Weeks',
    skills: const ['Data Analysis', 'Charts', 'Visualization'],
    supportedBy: 'Excelerate',
    rewards: 'Certificate + Data Analytics Experience',
    applicationDeadline: DateTime.now().add(const Duration(days: 1)),
    startDate: DateTime.now().add(const Duration(days: 7)),
  ),
  Internship(
    title: 'Project Management Associate Early Remote Internship',
    role: 'Project Management Associate Intern',
    description:
        'Develop project management skills by working on real organizational challenges and solutions.',
    scholarship: '\$1000',
    duration: '4 Weeks',
    skills: const ['Project Management', 'Planning', 'Communication'],
    supportedBy: 'Excelerate',
    rewards: 'Certificate + Project Experience',
    applicationDeadline: DateTime.now().add(const Duration(days: 12)),
    startDate: DateTime.now().add(const Duration(days: 20)),
  ),
  Internship(
    title: 'AI Powered Data Analysis Remote Internship',
    role: 'AI Data Analyst Intern',
    description:
        'Learn how artificial intelligence can be used for advanced data analysis and decision making.',
    scholarship: '\$1200',
    duration: '8 Weeks',
    skills: const ['AI', 'Data Analysis', 'Machine Learning'],
    supportedBy: 'Excelerate',
    rewards: 'Certificate + AI Analytics Experience',
    applicationDeadline: DateTime.now().add(const Duration(days: 6)),
    startDate: DateTime.now().add(const Duration(days: 14)),
  ),
];