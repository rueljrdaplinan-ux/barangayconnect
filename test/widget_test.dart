import 'package:flutter_test/flutter_test.dart';
import 'package:barangay_resident_app/main.dart'; // Siguroa nga sakto ni nga import

void main() {
  testWidgets('Splash screen loads correctly', (WidgetTester tester) async {
    // Ilisi ang MyApp og BarangayConnectApp
    await tester.pumpWidget(const MyApp());

    // Check kung naa ba ang text nga "Barangay Connect"
    expect(find.text('Barangay Connect'), findsOneWidget);
  });
}
