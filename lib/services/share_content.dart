import '../config/share_config.dart';
import '../models/hadith.dart';
import '../models/hadith_grade.dart';
import '../utils/hadith_attribution.dart';

/// Texte prêt à partager.
class ShareMessage {
  final String text;

  /// Objet (utilisé par les e-mails).
  final String subject;

  const ShareMessage(this.text, this.subject);
}

/// Construit les messages partagés : pur, testable, sans plugin.
class ShareContent {
  const ShareContent._();

  /// Phrase d'invitation du score (demandée pour faire connaître l'app).
  static const String quizInvitation =
      'Concurrençons-nous dans la science qu’Allah nous a offerte !';

  /// Référence, degré (libellé brut de la source s'il n'est pas classable)
  /// et site d'origine. HadeethEnc demande à être cité à côté du texte.
  static String hadithReference(Hadith hadith) {
    final grade = hadith.gradeLevel;
    final gradeLabel = grade == HadithGrade.unknown
        ? hadith.grade?.trim() ?? ''
        : grade.label;
    return [
      hadith.source.trim(),
      gradeLabel,
      HadithAttribution.siteNameFor(hadith.provider) ?? '',
    ].where((part) => part.isNotEmpty).join(' · ');
  }

  /// Met [text] entre guillemets, sauf si la source l'a déjà fait.
  static String quoted(String text) {
    final clean = text.trim();
    return clean.startsWith('«') ? clean : '« $clean »';
  }

  /// Le hadith en entier (jamais tronqué : texte religieux), introduction du
  /// rapporteur comprise, sa référence, puis la signature.
  static ShareMessage hadith(Hadith hadith, {String? url = ShareConfig.appStoreUrl}) {
    final source = hadithReference(hadith);
    final intro = hadith.narratorIntro?.trim() ?? '';
    final text = StringBuffer();
    if (intro.isNotEmpty) text.writeln(intro);
    text
      ..writeln(quoted(hadith.displayText))
      ..writeln(source.isEmpty ? '' : '($source)')
      ..writeln()
      ..write(ShareConfig.signature(url: url));
    return ShareMessage(
      text.toString().replaceAll('\n\n\n', '\n\n'),
      'Un hadith partagé depuis ${ShareConfig.appName}',
    );
  }

  /// « J’ai obtenu 8/10 au quiz de Deen (niveau Intermédiaire). … »
  static ShareMessage quizScore({
    required int correct,
    required int total,
    String? level,
    String? url = ShareConfig.appStoreUrl,
  }) {
    final levelText = level == null || level.isEmpty ? '' : ' (niveau $level)';
    return ShareMessage(
      'J’ai obtenu $correct/$total au quiz de ${ShareConfig.appName}'
      '$levelText. $quizInvitation À toi de jouer !\n\n'
      '${ShareConfig.signature(url: url)}',
      'Mon score au quiz de ${ShareConfig.appName}',
    );
  }
}
