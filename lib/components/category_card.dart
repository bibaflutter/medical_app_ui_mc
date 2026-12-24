import 'package:material_ui/material_ui.dart';

class CategoryCard extends StatelessWidget {
  const new({
    super.key, 
    required this.iconImagePath, 
    required this.categoryName,
  });

  final String iconImagePath;
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.deepPurple[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Image.asset(
              categoryName,
              height:30,
              // color: Colors.transparent,
            ),
            SizedBox(width: 10),
            Text(
              iconImagePath,
            ),
          ],
        ),
      ),
    );
  }
}