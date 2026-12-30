import '../models/hadith.dart';

/// Mentions de source des hadiths, réunies ici pour que chaque écran (et le
/// texte copié) crédite la source de la même façon.
///
/// HadeethEnc autorise la réutilisation gratuite de son contenu à condition
/// de ne pas modifier le texte et de citer HadeethEnc.com.
abstract final class HadithAttribution {
  /// Crédit d'une liste dont tout le contenu vient de HadeethEnc.
  static const String hadeethEncContent =
      'Contenu : Encyclopédie des hadiths traduits (HadeethEnc.com)';

  /// Crédit complet, affiché sous un hadith entier. Vide si origine inconnue.
  static String creditFor(HadithProvider provider) => switch (provider) {
        HadithProvider.hadeethEnc =>
          'Traduction et explication : Encyclopédie des hadiths '
              'traduits (HadeethEnc.com)',
        HadithProvider.nawawiLocal => 'Les 40 hadiths de l’imam An-Nawawî',
        HadithProvider.sunnah => 'Source : Sunnah.com',
        HadithProvider.other => '',
      };

  /// Nom court du site, pour les aperçus. Null si la source n'est pas un site.
  static String? siteNameFor(HadithProvider provider) => switch (provider) {
        HadithProvider.hadeethEnc => 'HadeethEnc.com',
        HadithProvider.sunnah => 'Sunnah.com',
        HadithProvider.nawawiLocal || HadithProvider.other => null,
      };

  /// Texte à copier : le hadith complet (introduction du rapporteur
  /// comprise), sa référence, son degré tel que donné par la source, et le
  /// crédit. Le texte circule hors de l'app : il doit porter sa source.
  static String shareText(Hadith hadith) {
    final grade = hadith.grade ?? '';
    return [
      hadith.narratorIntro ?? '',
      hadith.displayText,
      hadith.source,
      if (grade.isNotEmpty) 'Degré : $grade',
      creditFor(hadith.provider),
    ].where((part) => part.isNotEmpty).join('\n\n');
  }
}
