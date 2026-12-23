// import 'package:bloc_state_management/main.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:material_ui/material_ui.dart';

// void main() {
//   testWidgets('dashboard opens the arithmetic page', (tester) async {
//     await tester.pumpWidget(const MyApp());
//     expect(find.text('Dashboard'), findsOneWidget);

//     await tester.tap(find.text('Arithmetic'));
//     await tester.pumpAndSettle();

//     expect(find.text('First number'), findsOneWidget);
//     expect(find.text('Second number'), findsOneWidget);
//     expect(find.byType(FilledButton), findsNWidgets(4));
//   });

//   testWidgets('dashboard opens the student page and validates the form', (
//     tester,
//   ) async {
//     await tester.pumpWidget(const MyApp());

//     await tester.tap(find.text('StudentDetails'));
//     await tester.pumpAndSettle();
//     expect(find.text('Student Details (0)'), findsOneWidget);
//     expect(find.text('No students yet'), findsOneWidget);

//     await tester.tap(find.text('Add Student'));
//     await tester.pump();
//     expect(find.text('Enter a name'), findsOneWidget);
//     expect(find.text('Enter a valid age'), findsOneWidget);
//     expect(find.text('Enter a course'), findsOneWidget);
//   });
// }
