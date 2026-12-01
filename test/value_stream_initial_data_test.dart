import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rx_widgets/rx_widgets.dart';
import 'package:rxdart/rxdart.dart';

void main() {
  testWidgets(
      'A ValueStream with a value is shown on the first frame, without the placeholder',
      (tester) async {
    final subject = BehaviorSubject<String>.seeded('Hello');
    addTearDown(subject.close);

    await tester.pumpWidget(MaterialApp(
      home: ReactiveWidget<String>(stream: subject, widget: Text.new),
    ));

    expect(find.text('Hello'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('Later values of the ValueStream are still shown',
      (tester) async {
    final subject = BehaviorSubject<String>.seeded('Hello');
    addTearDown(subject.close);

    await tester.pumpWidget(MaterialApp(
      home: ReactiveBuilder<String>(
        stream: subject,
        builder: (_, data) => Text(data),
      ),
    ));
    subject.add('World');
    await tester.pump();

    expect(find.text('World'), findsOneWidget);
  });

  testWidgets('A ValueStream without a value shows the placeholder',
      (tester) async {
    final subject = BehaviorSubject<String>();
    addTearDown(subject.close);

    await tester.pumpWidget(MaterialApp(
      home: ReactiveWidget<String>(stream: subject, widget: Text.new),
    ));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('An explicit initialData wins over the ValueStream value',
      (tester) async {
    final subject = BehaviorSubject<String>.seeded('Hello');
    addTearDown(subject.close);

    await tester.pumpWidget(MaterialApp(
      home: ReactiveWidget<String>(
        stream: subject,
        initialData: 'Initial',
        widget: Text.new,
      ),
    ));

    expect(find.text('Initial'), findsOneWidget);
  });

  testWidgets('RxText shows a ValueStream value on the first frame',
      (tester) async {
    final subject = BehaviorSubject<String>.seeded('Hello');
    addTearDown(subject.close);

    await tester.pumpWidget(MaterialApp(home: RxText(subject)));

    expect(find.text('Hello'), findsOneWidget);
  });

  testWidgets(
      'ReactiveWidget2 shows both ValueStream values on the first frame',
      (tester) async {
    final first = BehaviorSubject<String>.seeded('Hello');
    final second = BehaviorSubject<int>.seeded(42);
    addTearDown(first.close);
    addTearDown(second.close);

    await tester.pumpWidget(MaterialApp(
      home: ReactiveWidget2<String, int>(
        stream1: first,
        stream2: second,
        widget: (text, number) => Text('$text $number'),
      ),
    ));

    expect(find.text('Hello 42'), findsOneWidget);
  });
}
