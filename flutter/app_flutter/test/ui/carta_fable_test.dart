// TraKer IA by mdls — Copyright (C) 2026 Mirko Del Sette. Tutti i diritti riservati.
//
// Carta Fable in alto (PC e telefono): si vede solo se la % Fable è stata
// letta nella settimana in corso.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:traker_ia/domain/analisi.dart';
import 'package:traker_ia/domain/modelli.dart';
import 'package:traker_ia/domain/preferenze.dart';
import 'package:traker_ia/domain/tempo.dart';
import 'package:traker_ia/domain/traduzioni/testi_it.dart';
import 'package:traker_ia/ui/app.dart';
import 'package:traker_ia/ui/stato_app.dart';

import 'servizi_finti.dart';

DateTime _t(String s) => interpreta(s)!;

// Sabato 14/11/2026: settimana iniziata martedì 10/11 alle 20:00.
StatoApp _stato(ServiziFinti f) =>
    StatoApp(f, orologio: () => _t('2026-11-14 12:00'), giri: false);

Future<StatoApp> _apri(WidgetTester tester, ServiziFinti f, Size taglia) async {
  tester.view.physicalSize = taglia;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final StatoApp s = _stato(f);
  await tester.runAsync(s.avvia);
  await tester.pumpWidget(TrakerApp(stato: s));
  await tester.pump();
  return s;
}

void main() {
  final List<Lettura> conFable = <Lettura>[
    Lettura(ora: _t('2026-11-14 09:00'), sett: 20, sess: 3, fable: 40),
    Lettura(ora: _t('2026-11-14 11:50'), sett: 23, sess: 8, fable: 47),
  ];

  test('ultimaFable: ultima lettura con Fable da inizio settimana', () {
    final DateTime da = _t('2026-11-10 20:00');
    final ({double valore, DateTime ora})? u = ultimaFable(conFable, da);
    expect(u?.valore, 47);
    expect(u?.ora, _t('2026-11-14 11:50'));
    // L'ultima senza Fable: vale la precedente.
    final List<Lettura> buco = <Lettura>[
      ...conFable,
      Lettura(ora: _t('2026-11-14 11:55'), sett: 24),
    ];
    expect(ultimaFable(buco, da)?.valore, 47);
    // Fable solo prima dell'inizio settimana: niente.
    expect(ultimaFable(conFable, _t('2026-11-14 11:51')), isNull);
    expect(ultimaFable(const <Lettura>[], da), isNull);
  });

  test('stato: carta Fable con valore e ora, assente senza dato', () async {
    final ServiziFinti f = ServiziFinti()..lett.addAll(conFable);
    final StatoApp s = _stato(f);
    await s.avvia();
    expect(s.cartaFable?.valore, 47);
    expect(s.cartaFable?.sotto, Testi.lettaAlle('11:50'));

    final ServiziFinti f2 = ServiziFinti()
      ..lett.add(Lettura(ora: _t('2026-11-14 11:50'), sett: 23, sess: 8));
    final StatoApp s2 = _stato(f2);
    await s2.avvia();
    expect(s2.cartaFable, isNull);
  });

  for (final Size taglia in const <Size>[
    Size(1300, 950),
    Size(900, 950),
    Size(420, 900),
  ]) {
    testWidgets('PC $taglia: carta Fable in alto con la %', (
      WidgetTester tester,
    ) async {
      final ServiziFinti f = ServiziFinti()..lett.addAll(conFable);
      await _apri(tester, f, taglia);
      expect(find.byKey(const ValueKey<String>('carta-fable')), findsOneWidget);
      expect(find.text(Testi.cartaFable), findsOneWidget);
      expect(find.text('47%'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('PC: senza dato Fable la carta non c\'è', (
    WidgetTester tester,
  ) async {
    final ServiziFinti f = ServiziFinti()
      ..lett.add(Lettura(ora: _t('2026-11-14 11:50'), sett: 23, sess: 8));
    await _apri(tester, f, const Size(1300, 950));
    expect(find.byKey(const ValueKey<String>('carta-fable')), findsNothing);
    expect(find.text(Testi.cartaSett), findsOneWidget);
  });

  testWidgets('telefono 360x780: mini Fable in testata, niente errori', (
    WidgetTester tester,
  ) async {
    final ServiziFinti f = ServiziFinti()
      ..tel = true
      ..cookie = 'sk'
      ..imp[Chiavi.permessiChiesti] = '1'
      ..batteria = true
      ..lett.addAll(conFable);
    await _apri(tester, f, const Size(360, 780));
    expect(find.byKey(const ValueKey<String>('mini-fable')), findsOneWidget);
    expect(find.text('47%'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
