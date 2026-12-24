import 'package:material_ui/material_ui.dart';
import 'package:medical_app_ui/components/category_card.dart';
import 'package:medical_app_ui/components/doctor_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            // app bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  // name 
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello,',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text( 
                        'Mitch Koko',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  // profile picture
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.person,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            //card => how do you feel
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.pink[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    // animation or cute picture
                    Container(
                      height: 100,
                      width: 100,
                      child: Expanded(
                        child: Image.asset(
                          fit: BoxFit.cover,
                          'assets/icons/doctor.png',
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    // how do you feel + button
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How do you feel?',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Fill out your medical card right now',
                            style: TextStyle(
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 12),
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple[300],
                              borderRadius: BorderRadius.circular(12)
                            ),

                            child: Center(
                              child: Text(
                                'Get Started',
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 25),
            //search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: IconButton(
                      onPressed: () {}, 
                      icon: Icon(
                        Icons.search,
                        color: Colors.deepPurple,
                      ),
                    ),
                    border: InputBorder.none,
                    hintText: 'How we can help you?',
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),
            // horizontal list view -> categoriesL surgeon et
            Container(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CategoryCard(
                    iconImagePath: 'Dentist', 
                    categoryName: 'assets/icons/tooth.png',
                  ),
                  CategoryCard(
                    iconImagePath: 'Surgeon', 
                    categoryName: 'assets/icons/avatar.png',
                  ),
                  CategoryCard(
                    iconImagePath: 'Pharmaist', 
                    categoryName: 'assets/icons/pills.png',
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            // doctor list
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Doctors list',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Expanded(
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  DoctorCard(
                    image: 'assets/images/doctor1.png', 
                    raiting: '4.9', 
                    title: 'Dr. Arlene McCoy', 
                    profession: 'Therapist,',
                  ),
                  DoctorCard(
                    image: 'assets/images/doctor2.png', 
                    raiting: '4.7', 
                    title: 'Dr. Janna McKenzie', 
                    profession: 'Dentist,',
                  ),
                  DoctorCard(
                    image: 'assets/images/doctor3.png', 
                    raiting: '4.6', 
                    title: 'Dr. Max Vebster', 
                    profession: 'Yrolog,',
                  ),
                  DoctorCard(
                    image: 'assets/images/doctor4.png', 
                    raiting: '4.5', 
                    title: 'Dr. Jackie Kidrow', 
                    profession: 'Ginekolog,',
                  ),
                ],
              )
            )
          ],
        ),
      ),
    );
  }
}

