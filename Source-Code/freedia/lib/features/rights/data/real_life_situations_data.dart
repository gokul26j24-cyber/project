import 'package:material_ui/material_ui.dart';

class RealLifeSituation {
  const RealLifeSituation({
    required this.title,
    required this.scenario,
    required this.rightApplied,
    required this.actionTip,
    required this.icon,
  });

  final String title;
  final String scenario;
  final String rightApplied;
  final String actionTip;
  final IconData icon;
}

abstract final class RealLifeSituationsData {
  static const List<RealLifeSituation> equality = [
    RealLifeSituation(
      title: 'Denied Entry at a Public Place',
      scenario:
          'A family is turned away from a public restaurant or park because of '
          'their caste, religion, or birthplace.',
      rightApplied: 'Article 15',
      actionTip:
          'No public place can discriminate on these grounds. You can report '
          'the incident to local authorities or the police.',
      icon: Icons.storefront_outlined,
    ),
    RealLifeSituation(
      title: 'Unfair Government Job Screening',
      scenario:
          'A qualified woman applies for a public-sector job but is rejected '
          'solely because of her gender.',
      rightApplied: 'Article 16',
      actionTip:
          'All eligible citizens must be judged fairly on merit. You can raise '
          'a formal grievance or challenge the unfair rule in court.',
      icon: Icons.work_outline_rounded,
    ),
  ];

  static const List<RealLifeSituation> freedom = [
    RealLifeSituation(
      title: 'Police Detention Without Reason',
      scenario:
          'Someone is picked up by the police and held overnight without being '
          'told why or allowed to call a lawyer.',
      rightApplied: 'Article 22',
      actionTip:
          'Every arrested person has the right to know the reason, contact a '
          'lawyer, and be produced before a magistrate within 24 hours.',
      icon: Icons.local_police_outlined,
    ),
    RealLifeSituation(
      title: 'Moving to Another City for Work',
      scenario:
          'A young graduate moves to a different state to rent a home, start '
          'a job, and speak peacefully about local civic issues.',
      rightApplied: 'Article 19',
      actionTip:
          'Citizens can freely move, live, work, and express opinions '
          'responsibly anywhere across India.',
      icon: Icons.location_city_outlined,
    ),
  ];

  static const List<RealLifeSituation> exploitation = [
    RealLifeSituation(
      title: 'Withholding Wages & Forced Work',
      scenario:
          'A worker is told they cannot leave their job until they pay back an '
          'unfair debt and is not given promised wages.',
      rightApplied: 'Article 23',
      actionTip:
          'Forced and bonded labour are strictly illegal. Seek help from the '
          'labour department, police, or legal aid services.',
      icon: Icons.warning_amber_rounded,
    ),
    RealLifeSituation(
      title: 'Child Working in a Hazardous Shop',
      scenario:
          'You see a 12-year-old working long hours in a dangerous workshop or '
          'brick kiln instead of attending school.',
      rightApplied: 'Article 24',
      actionTip:
          'Employing children below 14 in hazardous work is banned. You can '
          'report it confidentially to Childline (1098).',
      icon: Icons.child_care_outlined,
    ),
  ];

  static const List<RealLifeSituation> religion = [
    RealLifeSituation(
      title: 'Forced Religious Class at School',
      scenario:
          'A student in a government-aided school is pressured to attend a '
          'religious instruction class against their family’s wishes.',
      rightApplied: 'Article 28',
      actionTip:
          'Students cannot be forced into religious classes without consent '
          'in aided schools; state-funded schools cannot teach religion at all.',
      icon: Icons.school_outlined,
    ),
    RealLifeSituation(
      title: 'Peaceful Festival Celebration',
      scenario:
          'A community gathers peacefully to celebrate a religious festival '
          'while following local safety and noise rules.',
      rightApplied: 'Article 25',
      actionTip:
          'Everyone can freely practice their faith peacefully, subject to '
          'public order, morality, and health.',
      icon: Icons.celebration_outlined,
    ),
  ];

  static const List<RealLifeSituation> culturalEducational = [
    RealLifeSituation(
      title: 'Admission Refused Over Language',
      scenario:
          'A qualifying student is denied admission to a state-aided college '
          'simply because their mother tongue is different.',
      rightApplied: 'Article 29',
      actionTip:
          'State-funded institutions cannot refuse admission based only on '
          'language, religion, race, or caste.',
      icon: Icons.translate_rounded,
    ),
    RealLifeSituation(
      title: 'Starting a Minority Community School',
      scenario:
          'A linguistic minority community opens a school to preserve its '
          'heritage while teaching the regular curriculum.',
      rightApplied: 'Article 30',
      actionTip:
          'Minorities have the right to establish and manage their own '
          'educational institutions without unfair bias in government aid.',
      icon: Icons.account_balance_outlined,
    ),
  ];

  static const List<RealLifeSituation> remedies = [
    RealLifeSituation(
      title: 'Unlawful Detention of a Family Member',
      scenario:
          'A person is kept in custody illegally and the police refuse to '
          'release them or explain the arrest.',
      rightApplied: 'Habeas Corpus (Art. 32)',
      actionTip:
          'Family members can approach the High Court (Art. 226) or Supreme '
          'Court (Art. 32) for a Habeas Corpus writ to secure their release.',
      icon: Icons.gavel_rounded,
    ),
    RealLifeSituation(
      title: 'Public Office Refuses Its Legal Duty',
      scenario:
          'A government office repeatedly ignores an eligible citizen’s '
          'application without any valid legal reason.',
      rightApplied: 'Mandamus (Art. 32)',
      actionTip:
          'Courts can issue a writ of Mandamus commanding the official to '
          'perform their legal duty fairly and promptly.',
      icon: Icons.assignment_turned_in_outlined,
    ),
  ];
}
