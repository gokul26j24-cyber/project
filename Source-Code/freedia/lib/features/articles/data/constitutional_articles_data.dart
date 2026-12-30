class ConstitutionalArticle {
  const ConstitutionalArticle({
    required this.code,
    required this.title,
    required this.category,
    required this.shortExplanation,
  });

  final String code;
  final String title;
  final String category;
  final String shortExplanation;
}

abstract final class ConstitutionalArticlesData {
  static const List<ConstitutionalArticle> all = [
    ConstitutionalArticle(
      code: 'Art. 12',
      title: 'Definition of the State',
      category: 'General',
      shortExplanation:
          'Defines what "State" means for fundamental rights, including the '
          'central and state governments, Parliament, legislatures, and local '
          'authorities.',
    ),
    ConstitutionalArticle(
      code: 'Art. 13',
      title: 'Laws Inconsistent with Rights',
      category: 'General',
      shortExplanation:
          'Declares that any law violating fundamental rights is void, '
          'empowering courts to review and strike down unfair laws.',
    ),
    ConstitutionalArticle(
      code: 'Art. 14',
      title: 'Equality Before Law',
      category: 'Equality',
      shortExplanation:
          'Guarantees that every person is equal before the law and receives '
          'equal protection of the laws.',
    ),
    ConstitutionalArticle(
      code: 'Art. 15',
      title: 'Prohibition of Discrimination',
      category: 'Equality',
      shortExplanation:
          'Forbids discrimination by the state based only on religion, race, '
          'caste, sex, or place of birth.',
    ),
    ConstitutionalArticle(
      code: 'Art. 16',
      title: 'Equality in Public Employment',
      category: 'Equality',
      shortExplanation:
          'Ensures equal opportunity for all eligible citizens in matters of '
          'government jobs and appointments.',
    ),
    ConstitutionalArticle(
      code: 'Art. 17',
      title: 'Abolition of Untouchability',
      category: 'Equality',
      shortExplanation:
          'Completely abolishes untouchability and makes practicing it in any '
          'form a punishable offence.',
    ),
    ConstitutionalArticle(
      code: 'Art. 18',
      title: 'Abolition of Titles',
      category: 'Equality',
      shortExplanation:
          'Prohibits the state from granting titles of nobility; only '
          'military and academic distinctions are allowed.',
    ),
    ConstitutionalArticle(
      code: 'Art. 19',
      title: 'Six Fundamental Freedoms',
      category: 'Freedom',
      shortExplanation:
          'Protects freedom of speech, peaceful assembly, forming '
          'associations, free movement, residence, and profession.',
    ),
    ConstitutionalArticle(
      code: 'Art. 20',
      title: 'Protection in Respect of Conviction',
      category: 'Freedom',
      shortExplanation:
          'Protects against retroactive punishment, double jeopardy, and '
          'being forced to testify against oneself.',
    ),
    ConstitutionalArticle(
      code: 'Art. 21',
      title: 'Life and Personal Liberty',
      category: 'Freedom',
      shortExplanation:
          'Ensures no person is deprived of life or personal liberty except '
          'according to fair procedure established by law.',
    ),
    ConstitutionalArticle(
      code: 'Art. 21A',
      title: 'Right to Education',
      category: 'Freedom',
      shortExplanation:
          'Makes free and compulsory elementary education a fundamental right '
          'for all children aged 6 to 14 years.',
    ),
    ConstitutionalArticle(
      code: 'Art. 22',
      title: 'Protection Against Arrest & Detention',
      category: 'Freedom',
      shortExplanation:
          'Grants arrested persons the right to know the grounds, consult a '
          'lawyer, and appear before a magistrate within 24 hours.',
    ),
    ConstitutionalArticle(
      code: 'Art. 23',
      title: 'Ban on Trafficking & Forced Labour',
      category: 'Exploitation',
      shortExplanation:
          'Prohibits human trafficking, begar (unpaid work), and all other '
          'forms of forced or bonded labour.',
    ),
    ConstitutionalArticle(
      code: 'Art. 24',
      title: 'Prohibition of Child Labour',
      category: 'Exploitation',
      shortExplanation:
          'Bans employing children below age 14 in factories, mines, or any '
          'hazardous occupations.',
    ),
    ConstitutionalArticle(
      code: 'Art. 25',
      title: 'Freedom of Conscience & Religion',
      category: 'Religion',
      shortExplanation:
          'Gives everyone the freedom to profess, practice, and peacefully '
          'propagate any religion, subject to public order and health.',
    ),
    ConstitutionalArticle(
      code: 'Art. 26',
      title: 'Manage Religious Affairs',
      category: 'Religion',
      shortExplanation:
          'Allows religious denominations to establish and manage their own '
          'religious and charitable institutions lawfully.',
    ),
    ConstitutionalArticle(
      code: 'Art. 27',
      title: 'No Tax for Promoting Religion',
      category: 'Religion',
      shortExplanation:
          'Prevents the state from compelling anyone to pay taxes meant for '
          'promoting or maintaining any specific religion.',
    ),
    ConstitutionalArticle(
      code: 'Art. 28',
      title: 'Religious Instruction in Schools',
      category: 'Religion',
      shortExplanation:
          'Bars religious instruction in fully state-funded schools and '
          'protects students from mandatory religious lessons.',
    ),
    ConstitutionalArticle(
      code: 'Art. 29',
      title: 'Protection of Minority Interests',
      category: 'Cultural & Ed.',
      shortExplanation:
          'Protects distinct languages, scripts, and cultures, and ensures '
          'fair admission in state-aided institutions.',
    ),
    ConstitutionalArticle(
      code: 'Art. 30',
      title: 'Minority Educational Institutions',
      category: 'Cultural & Ed.',
      shortExplanation:
          'Grants religious and linguistic minorities the right to establish '
          'and administer their own educational institutions.',
    ),
    ConstitutionalArticle(
      code: 'Art. 31',
      title: 'Right to Property (Repealed)',
      category: 'General',
      shortExplanation:
          'Originally a fundamental right; repealed in 1978 by the 44th '
          'Amendment and moved to Article 300A as a legal right.',
    ),
    ConstitutionalArticle(
      code: 'Art. 32',
      title: 'Constitutional Remedies',
      category: 'Remedies',
      shortExplanation:
          'Allows citizens to directly move the Supreme Court to enforce '
          'fundamental rights through writs like Habeas Corpus.',
    ),
    ConstitutionalArticle(
      code: 'Art. 33',
      title: 'Rights of Armed Forces',
      category: 'General',
      shortExplanation:
          'Empowers Parliament to restrict certain fundamental rights for '
          'armed forces and police to ensure discipline and duty.',
    ),
    ConstitutionalArticle(
      code: 'Art. 34',
      title: 'Restrictions During Martial Law',
      category: 'General',
      shortExplanation:
          'Allows Parliament to limit fundamental rights when martial law is '
          'in force in any area of the country.',
    ),
    ConstitutionalArticle(
      code: 'Art. 35',
      title: 'Power to Make Laws on Rights',
      category: 'General',
      shortExplanation:
          'Gives Parliament the exclusive power to make laws enforcing '
          'specific fundamental rights, keeping them uniform nationwide.',
    ),
  ];

  static const List<String> categories = [
    'All',
    'General',
    'Equality',
    'Freedom',
    'Exploitation',
    'Religion',
    'Cultural & Ed.',
    'Remedies',
  ];
}
