// TraKer IA by mdls — Copyright (C) 2026 Mirko Del Sette. Tutti i diritti riservati.
//
// Strato ui: tema scuro "Strumento" (01/12/2026): grafite calda, numeri in
// Barlow Semi Condensed, carte unite in fasce divise da righe sottili.
import 'package:flutter/foundation.dart'
    show LicenseEntryWithLineBreaks, LicenseRegistry;
import 'package:flutter/services.dart' show rootBundle;
import 'package:material_ui/material_ui.dart';

/// Colori dell'app.
abstract final class Colori {
  /// Sfondo finestra.
  static const Color sfondo = Color(0xFF171614);

  /// Sfondo carte.
  static const Color carta = Color(0xFF1F1E1B);

  /// Sfondo campi e tasti.
  static const Color carta2 = Color(0xFF2A2825);

  /// Bordi.
  static const Color bordo = Color(0xFF35322D);

  /// Testo normale.
  static const Color testo = Color(0xFFEDE8DC);

  /// Testo spento.
  static const Color spento = Color(0xFF9A9486);

  /// Linea settimanale.
  static const Color sett = Color(0xFF60A5FA);

  /// Area sotto la linea settimanale.
  static const Color settArea = Color(0xFF1F2B38);

  /// Linea sessione 5 ore.
  static const Color sess = Color(0xFFFB923C);

  /// Linea Fable (rosa della tavolozza linee, stile_linee.dart).
  static const Color fable = Color(0xFFF472B6);

  /// Note.
  static const Color nota = Color(0xFFB9A0E0);

  /// Reset.
  static const Color reset = Color(0xFF5B564D);

  /// Fascia lavoro.
  static const Color lavoro = Color(0xFF1A2A1F);

  /// Linea settimana oltre la soglia del giorno (rosso).
  static const Color settRossa = Color(0xFFEF4444);

  /// Linea ideale del piano (verde, tratteggio lungo).
  static const Color ideale = Color(0xFF4ADE80);

  /// Linea adattiva del piano (giallo, puntini).
  static const Color adattiva = Color(0xFFFACC15);

  /// Giorno senza lavoro nel piano (grigio tenue).
  static const Color giornoSpento = Color(0x0FFFFFFF);

  /// Riga verticale tra due giorni del piano.
  static const Color confineGiorno = Color(0xFF4A463F);

  /// Pallino legenda lavoro.
  static const Color lavoroLegenda = Color(0xFF2F5A3C);

  /// Ok / sceso.
  static const Color ok = Color(0xFF7CC79A);

  /// Errore / salito.
  static const Color errore = Color(0xFFE57F72);

  /// Griglia grafico.
  static const Color griglia = Color(0xFF2B2926);

  /// Accento (tasti principali, modelli accesi).
  static const Color accento = Color(0xFF4C7DAF);

  /// Skill accese.
  static const Color skill = Color(0xFF8466C4);

  /// Sfondo tasto inizio lavoro.
  static const Color inizioSfondo = Color(0xFF1C3326);

  /// Sfondo tasto fine lavoro.
  static const Color fineSfondo = Color(0xFF3A2422);
}

/// Caratteri (SIL OFL 1.1, assets/fonts).
abstract final class Caratteri {
  /// Testo normale.
  static const String testo = 'Barlow';

  /// Numeri grandi e titoli (stretto, da strumento).
  static const String numeri = 'BarlowSemiCondensed';
}

/// Misure di testo.
abstract final class Misure {
  /// Testo piccolo.
  static const double piccolo = 12;

  /// Testo normale.
  static const double normale = 13.5;

  /// Numero grande delle carte.
  static const double carta = 42;

  /// Simbolo accanto al numero grande (es. %).
  static const double cartaSimbolo = 20;
}

/// Stile piccolo spento.
const TextStyle stilePiccolo = TextStyle(
  fontFamily: Caratteri.testo,
  color: Colori.spento,
  fontSize: Misure.piccolo,
);

/// Stile titolo (spento, medio, un filo spaziato).
const TextStyle stileTitolo = TextStyle(
  fontFamily: Caratteri.testo,
  color: Colori.spento,
  fontSize: Misure.normale,
  fontWeight: FontWeight.w500,
  letterSpacing: 0.4,
);

/// Stile testo normale.
const TextStyle stileNormale = TextStyle(
  fontFamily: Caratteri.testo,
  color: Colori.testo,
  fontSize: Misure.normale,
);

/// Stile del numero grande delle carte ([colore] = colore della misura).
TextStyle stileNumero(Color colore, {double dimensione = Misure.carta}) =>
    TextStyle(
      fontFamily: Caratteri.numeri,
      color: colore,
      fontSize: dimensione,
      fontWeight: FontWeight.w600,
      height: 1,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );

/// Registra la licenza dei caratteri Barlow nella pagina Licenze.
void registraLicenzaCaratteri() {
  LicenseRegistry.addLicense(() async* {
    final String testo = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(<String>['Barlow'], testo);
  });
}

/// Tema scuro dell'app.
ThemeData temaScuro() {
  const ColorScheme cs = ColorScheme.dark(
    primary: Colori.accento,
    onPrimary: Colors.white,
    secondary: Colori.skill,
    surface: Colori.carta,
    onSurface: Colori.testo,
    error: Colori.errore,
  );
  final OutlineInputBorder bordoCampo = OutlineInputBorder(
    borderRadius: BorderRadius.circular(6),
    borderSide: BorderSide.none,
  );
  return ThemeData(
    fontFamily: Caratteri.testo,
    colorScheme: cs,
    scaffoldBackgroundColor: Colori.sfondo,
    canvasColor: Colori.carta2,
    dialogTheme: DialogThemeData(
      backgroundColor: Colori.sfondo,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: const BorderSide(color: Colori.bordo),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: Colori.bordo,
      thickness: 1,
      space: 1,
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: Colori.carta2,
        border: Border.all(color: Colori.spento),
        borderRadius: BorderRadius.circular(4),
      ),
      textStyle: stileNormale,
      waitDuration: const Duration(milliseconds: 250),
      showDuration: const Duration(seconds: 30),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colori.carta2,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      border: bordoCampo,
      enabledBorder: bordoCampo,
      focusedBorder: bordoCampo.copyWith(
        borderSide: const BorderSide(color: Colori.accento),
      ),
      labelStyle: stilePiccolo,
      hintStyle: stilePiccolo,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Colors.transparent,
        foregroundColor: Colori.testo,
        disabledBackgroundColor: Colors.transparent,
        disabledForegroundColor: Colori.reset,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(color: Colori.bordo),
        ),
        textStyle: const TextStyle(
          fontFamily: Caratteri.testo,
          fontSize: Misure.normale,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: Colori.accento,
      inactiveTrackColor: Colori.carta2,
      thumbColor: Colori.accento,
      trackHeight: 4,
    ),
    checkboxTheme: CheckboxThemeData(
      side: const BorderSide(color: Colori.spento),
      fillColor: WidgetStateProperty.resolveWith(
        (Set<WidgetState> s) =>
            s.contains(WidgetState.selected) ? Colori.accento : null,
      ),
    ),
    // Niente animazioni lunghe: leggerezza.
    splashFactory: NoSplash.splashFactory,
  );
}

/// Stile tasto principale (pieno chiaro, testo scuro).
ButtonStyle stileAccento() => FilledButton.styleFrom(
  backgroundColor: Colori.testo,
  foregroundColor: Colori.sfondo,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
);

/// Carta (riquadro) dell'app.
class Carta extends StatelessWidget {
  /// Crea una carta.
  const Carta({required this.child, super.key, this.padding});

  /// Contenuto.
  final Widget child;

  /// Margine interno.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colori.carta,
      borderRadius: BorderRadius.circular(8),
    ),
    padding: padding ?? const EdgeInsets.all(14),
    child: child,
  );
}

/// Fascia: una sola carta con dentro più misure, divise da righe sottili.
/// [righe] = righe di misure (ognuna una lista, tutte larghe uguali o con
/// [flessi]); tra le righe una riga orizzontale.
class Fascia extends StatelessWidget {
  /// Crea la fascia.
  const Fascia({required this.righe, super.key, this.flessi});

  /// Righe di misure.
  final List<List<Widget>> righe;

  /// Larghezza relativa di ogni misura (stessa forma di [righe]); null = 1.
  final List<List<int>>? flessi;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colori.carta,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (int r = 0; r < righe.length; r++) ...<Widget>[
          if (r > 0) const Divider(),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (int i = 0; i < righe[r].length; i++) ...<Widget>[
                  if (i > 0) const VerticalDivider(width: 1),
                  Expanded(flex: flessi?[r][i] ?? 1, child: righe[r][i]),
                ],
              ],
            ),
          ),
        ],
      ],
    ),
  );
}

/// Scala sotto la barra: tacche 0 25 50 75 100.
class Tacche extends StatelessWidget {
  /// Crea la scala.
  const Tacche({super.key});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: <Widget>[
      for (final String t in <String>['0', '25', '50', '75', '100'])
        Text(
          t,
          style: const TextStyle(
            fontFamily: Caratteri.numeri,
            color: Colori.reset,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
    ],
  );
}
