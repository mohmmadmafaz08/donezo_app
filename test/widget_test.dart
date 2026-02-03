import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:donezo/main.dart';

void main() {
  testWidgets('Todo app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TodoApp());

    // Verify that the app starts with no todos
    expect(find.text('No todos yet! Add one above.'), findsOneWidget);

    // Verify the title is present
    expect(find.text('My Todo List'), findsOneWidget);

    // Verify the input field is present
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('Can add a todo', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const TodoApp());

    // Enter text in the TextField
    await tester.enterText(find.byType(TextField), 'Buy groceries');

    // Tap the add button
    await tester.tap(find.byIcon(Icons.add));

    // Rebuild the widget after the state change
    await tester.pump();

    // Verify the todo appears in the list
    expect(find.text('Buy groceries'), findsOneWidget);

    // Verify the empty message is gone
    expect(find.text('No todos yet! Add one above.'), findsNothing);
  });

  testWidgets('Can complete a todo', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const TodoApp());

    // Add a todo
    await tester.enterText(find.byType(TextField), 'Test todo');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Find and tap the checkbox
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    // The checkbox should now be checked
    final Checkbox checkbox = tester.widget(find.byType(Checkbox));
    expect(checkbox.value, true);
  });

  testWidgets('Can delete a todo', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const TodoApp());

    // Add a todo
    await tester.enterText(find.byType(TextField), 'Delete me');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify it exists
    expect(find.text('Delete me'), findsOneWidget);

    // Tap the delete button
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    // Verify it's gone
    expect(find.text('Delete me'), findsNothing);
    expect(find.text('No todos yet! Add one above.'), findsOneWidget);
  });
}