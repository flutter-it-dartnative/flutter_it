import 'package:dartnative/dartnative.dart';
import 'package:dartnative/testing.dart';
import 'package:flutter_it/flutter_it.dart';
import 'package:test/test.dart';

class _SmokeModel {
  final ValueNotifier<int> counter = ValueNotifier<int>(1);
  late final ValueListenable<int> doubled = counter.map((v) => v * 2);
  late final Command<void, int> increment = Command.createSyncNoParam<int>(
    () => ++counter.value,
    initialValue: 1,
  );
}

class _SmokeWidget extends StatelessWidget {
  const _SmokeWidget();

  @override
  Widget build(BuildContext context) {
    final value = watchValue((_SmokeModel m) => m.doubled);
    return Text('doubled:$value');
  }
}

void main() {
  tearDown(() async {
    await di.reset();
  });

  test(
    'umbrella export integrates get_it, listen_it, command_it, and watch_it',
    () {
      return WidgetTester.run((tester) async {
        final model = _SmokeModel();
        di.registerSingleton<_SmokeModel>(model);

        await tester.pumpWidget(const App(home: _SmokeWidget()));
        expect(find.text('doubled:2').evaluate(), hasLength(1));

        model.increment.run();
        await tester.pump();
        expect(find.text('doubled:4').evaluate(), hasLength(1));
      });
    },
  );
}
