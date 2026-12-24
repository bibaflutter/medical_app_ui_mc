import 'package:material_ui/material_ui.dart';
import 'package:medical_app_ui/pages/home_page.dart';

void main() {
  runApp(const MedicalAppUi());
}

class MedicalAppUi extends StatelessWidget {
  const MedicalAppUi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
    );
  }
}