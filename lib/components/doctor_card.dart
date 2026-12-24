import 'package:material_ui/material_ui.dart';

class DoctorCard extends StatelessWidget {
  const new({
    super.key, 
    required this.image, 
    required this.raiting, 
    required this.title, 
    required this.profession,
  });

  
  final String image;
  final String raiting;
  final String title;
  final String profession;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.deepPurple[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            //picture of doctor
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                image,
                height: 100,
              ),
            ),
            SizedBox(height: 10),
            // raiting out of 5
            Row(
              children: [
                Icon(
                  Icons.star,
                  color: Colors.yellow[600],
                ),
                Text(
                  raiting,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            // doctor name
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 5),

            //doctor title
            Text(
              profession + ' 7 y.e'
            ),
          ],
        ),
      ),
    );
  }
}