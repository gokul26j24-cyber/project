import 'package:material_ui/material_ui.dart';

import 'right_to_equality_data.dart';

abstract final class CulturalEducationalData {
  static const List<ArticleLesson> articles = [
    ArticleLesson(
      articleCode: 'Article 29',
      title: 'Protection of Language, Script & Culture',
      simpleDefinition:
          'Gives any section of citizens with a distinct language, script, or '
          'culture the right to preserve and promote it. It also ensures no '
          'citizen can be denied admission into a government or state-aided '
          'school or college only because of religion, race, caste, or '
          'language.',
      realLifeExamples: [
        'Protecting language & script: A community speaking a regional or '
            'tribal language can run cultural workshops, publish books, and '
            'teach its script to younger generations.',
        'Protecting culture: Local festivals, folk music, dance forms, and '
            'traditional crafts can be freely celebrated and preserved without '
            'interference.',
        'Fair admission: A student cannot be refused admission to a '
            'government-funded college simply because they speak a different '
            'mother tongue or follow a different faith.',
      ],
      keyTakeaway:
          'Every community can preserve its language, script, and culture freely.',
      icon: Icons.translate_rounded,
    ),
    ArticleLesson(
      articleCode: 'Article 30',
      title: 'Rights of Minorities for Education',
      simpleDefinition:
          'Grants religious and linguistic minorities the right to establish '
          'and administer their own educational institutions. When giving '
          'financial aid, the government cannot discriminate against an '
          'institution just because it is managed by a minority group.',
      realLifeExamples: [
        'Minority educational institution: A linguistic minority community '
            'living in another state can open a school that teaches regular '
            'subjects alongside their own language and heritage.',
        'Religious minority college: A religious minority trust can set up '
            'and manage a college or university while following general '
            'academic standards for quality and safety.',
        'Equal government aid: If the state provides grants to schools, it '
            'cannot deny funding to a qualifying minority-run school solely '
            'because of who manages it.',
      ],
      keyTakeaway:
          'Minorities can establish and manage their own schools and colleges without unfair bias.',
      icon: Icons.school_outlined,
    ),
  ];
}
