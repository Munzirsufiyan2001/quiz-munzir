import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String token;
  const HomePage({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ""),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Location Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.location_on, color: Colors.black87, size: 22),
                      SizedBox(width: 5),
                      Text(
                        "Seattle, USA",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(
                      "https://img.icons8.com/ios-filled/50/user.png",
                    ), // replace with profile
                    backgroundColor: Colors.grey,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              /// Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: "Search doctor...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),

              const SizedBox(height: 20),

              /// Banner
              Container(
                height: 130,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.teal.shade100,
                  image: const DecorationImage(
                    image: AssetImage("asset/bann.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                padding: const EdgeInsets.all(15),
                alignment: Alignment.bottomLeft,
                child: const Text(
                  "Looking for \nSpecialist Doctors?\nSchedule an appointment with\n our top doctors.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// Categories Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Categories",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Text("See All", style: TextStyle(color: Colors.blue)),
                ],
              ),

              const SizedBox(height: 15),

              /// Categories Grid
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  categoryItem(
                    "Dentistry",
                    Icons.medical_services_outlined,
                    Colors.pink.shade200,
                  ),
                  categoryItem(
                    "Cardiology",
                    Icons.favorite_outline,
                    Colors.green.shade200,
                  ),
                  categoryItem(
                    "Pulmonology",
                    Icons.air_outlined,
                    Colors.orange.shade200,
                  ),
                  categoryItem(
                    "General",
                    Icons.local_hospital_outlined,
                    Colors.purple.shade200,
                  ),
                  categoryItem(
                    "Neurology",
                    Icons.psychology_outlined,
                    Colors.teal.shade200,
                  ),
                  categoryItem(
                    "Gastro",
                    Icons.food_bank_outlined,
                    Colors.deepPurple.shade200,
                  ),
                  categoryItem(
                    "Laboratory",
                    Icons.science_outlined,
                    Colors.red.shade200,
                  ),
                  categoryItem(
                    "Vaccination",
                    Icons.vaccines_outlined,
                    Colors.lightBlue.shade200,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              /// Nearby Medical Centers Header
              const Text(
                "Nearby Medical Centers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 15),

              /// Nearby Medical Centers
              SizedBox(
                height: 220,

                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    nearbyItem("Sunrise Health Clinic", "asset/clic2.png"),
                    nearbyItem("Golden Cardiology", "asset/clic1.png"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Category Item Widget
  static Widget categoryItem(String title, IconData icon, Color bgColor) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget nearbyItem(String title, String imagePath) {
    return Container(
      width: 200, // 👈 width barhaya
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Box
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              imagePath,
              height: 160, // 👈 height barhayi
              width: 200, // 👈 width barhayi
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),

          // Text niche
          Text(
            title,
            style: const TextStyle(
              fontSize: 16, // 👈 font thoda bara
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
