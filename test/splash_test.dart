import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:getx_api/main.dart';
import 'package:getx_api/view/auth/login/login_view.dart';
import 'package:getx_api/view/home/home_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> startApp(WidgetTester tester) async {
  await tester.pumpWidget(const MyApp());
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

void main() {
  tearDown(Get.reset);

  testWidgets('first launch goes to the login screen', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await startApp(tester);
    expect(find.byType(LoginView), findsOneWidget);
  });

  testWidgets('a saved token goes to the home screen', (tester) async {
    SharedPreferences.setMockInitialValues({'token': 'abc'});
    await startApp(tester);
    expect(find.byType(HomeView), findsOneWidget);
  });
}
