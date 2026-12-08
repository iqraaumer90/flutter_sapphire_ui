import 'package:flutter/material.dart';
import 'package:flutter_drawer/cart_screen.dart';
import 'package:flutter_drawer/new_arrivals_screen.dart';
import 'wishlist_screen.dart';

class FashionHome extends StatefulWidget {
  const FashionHome({super.key});

  @override
  State<FashionHome> createState() => _FashionHomeState();
}

class _FashionHomeState extends State<FashionHome> {
  String selectedPage = 'Home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F0E8),

      appBar: AppBar(
        backgroundColor: Color(0xFFF4F0E8),
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF263B35)),
        title: Text(
          'S A P P H I R E',
          style: TextStyle(
            color: Color(0xFF263B35),
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return CartScreen();
            },));
          }, icon: Icon(Icons.shopping_bag_outlined)),
        ],
      ),

      drawer: Drawer(
        backgroundColor: Color(0xFFF4F0E8),
        width: 290,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: 55,
                bottom: 25,
                left: 20,
                right: 20,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF263B35), Color(0xFF40594F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Color(0xFFC6A77A), width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: Color(0xFFE5EBE4),
                      child: Icon(
                        Icons.person,
                        size: 35,
                        color: Color(0xFF263B35),
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    'Welcome Back!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    'fashionlover@gmail.com',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),

                  SizedBox(height: 12),

                  Container(height: 2, width: 45, color: Color(0xFFC6A77A)),
                ],
              ),
            ),

            SizedBox(height: 15),

            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 12),
                children: [
                  ListTile(
                    leading: Icon(Icons.home_outlined),
                    title: Text(
                      'Home',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    selected: selectedPage == 'Home',
                    selectedTileColor: Color(0xFFE5EBE4),
                    selectedColor: Color(0xFF263B35),
                    iconColor: Color(0xFF263B35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'Home';
                      });
                      Navigator.pop(context);
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.fiber_new_outlined),
                    title: Text(
                      'New Arrivals',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    selected: selectedPage == 'New Arrivals',
                    selectedTileColor: Color(0xFFE5EBE4),
                    selectedColor: Color(0xFF263B35),
                    iconColor: Color(0xFF263B35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'New Arrivals';
                      });
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return NewArrivalsScreen();
                          },
                        ),
                      );
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.checkroom_outlined),
                    title: Text(
                      'Unstitched',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    selected: selectedPage == 'Unstitched',
                    selectedTileColor: Color(0xFFE5EBE4),
                    selectedColor: Color(0xFF263B35),
                    iconColor: Color(0xFF263B35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'Unstitched';
                      });
                      Navigator.pop(context);
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.shopping_bag_outlined),
                    title: Text(
                      'Ready to Wear',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    selected: selectedPage == 'Ready to Wear',
                    selectedTileColor: Color(0xFFE5EBE4),
                    selectedColor: Color(0xFF263B35),
                    iconColor: Color(0xFF263B35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'Ready to Wear';
                      });
                      Navigator.pop(context);
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.favorite_border),
                    title: Text(
                      'Wishlist',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    selected: selectedPage == 'Wishlist',
                    selectedTileColor: Color(0xFFE5EBE4),
                    selectedColor: Color(0xFF263B35),
                    iconColor: Color(0xFF263B35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'Wishlist';
                      });
                      Navigator.pop(context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WishlistScreen(),
                        ),
                      );
                    },
                  ),

                  Divider(color: Color(0xFFD8D1C5), height: 25),

                  ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text(
                      'My Account',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'My Account';
                      });
                      Navigator.pop(context);
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.settings_outlined),
                    title: Text(
                      'Settings',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'Settings';
                      });
                      Navigator.pop(context);
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.support_agent),
                    title: Text(
                      'Customer Support',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'Customer Support';
                      });
                      Navigator.pop(context);
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text(
                      'About Sapphire',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    onTap: () {
                      setState(() {
                        selectedPage = 'About Sapphire';
                      });
                      Navigator.pop(context);
                    },
                  ),

                  ListTile(
                    leading: Icon(Icons.logout),
                    title: Text(
                      'Logout',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Color(0xFF9A9A8F),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),

            Divider(color: Color(0xFFD8D1C5)),

            Padding(
              padding: EdgeInsets.only(bottom: 18, top: 8),
              child: Text(
                'S A P P H I R E',
                style: TextStyle(
                  color: Color(0xFF263B35),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
            ),
          ],
        ),
      ),

      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Promotional Banner
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              height: 220,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset('assets/banner_img.png', fit: BoxFit.cover),

                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xCC182923), Colors.transparent],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'NEW COLLECTION',
                          style: TextStyle(
                            color: Color(0xFFE4C99F),
                            fontSize: 12,
                            letterSpacing: 3,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(height: 12),

                        Text(
                          'Discover Your\nStyle',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 12),

                        Text(
                          'Elegance in every detail',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 28),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Explore Collections',
                style: TextStyle(
                  color: Color(0xFF263B35),
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'VIEW ALL',
                style: TextStyle(
                  color: Color(0xFF9A7950),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),

          SizedBox(height: 16),

          // First row of collection images
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/unstitched.png',
                        height: 205,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 205,
                            color: Color(0xFFE5EBE4),
                            child: Icon(Icons.image_not_supported),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 9),

                    Text(
                      'Unstitched',
                      style: TextStyle(
                        color: Color(0xFF263B35),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'Explore the collection',
                      style: TextStyle(color: Colors.black54, fontSize: 11),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/ready_to_wear.png',
                        height: 205,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 205,
                            color: Color(0xFFE8DFD2),
                            child: Icon(Icons.image_not_supported),
                          );
                        },
                      ),
                    ),

                    SizedBox(height: 9),

                    Text(
                      'Ready to Wear',
                      style: TextStyle(
                        color: Color(0xFF263B35),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'Style your moments',
                      style: TextStyle(color: Colors.black54, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 22),

          // Second row of collection images
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/formal_dress.png',
                        height: 205,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(height: 9),

                    Text(
                      'Formal Collection',
                      style: TextStyle(
                        color: Color(0xFF263B35),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'Elegance for every event',
                      style: TextStyle(color: Colors.black54, fontSize: 11),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        'assets/summer_collection.png',
                        height: 205,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    SizedBox(height: 9),

                    Text(
                      'Summer Collection',
                      style: TextStyle(
                        color: Color(0xFF263B35),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'Fresh seasonal styles',
                      style: TextStyle(color: Colors.black54, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 25),

          Center(
            child: Text(
              'S A P P H I R E',
              style: TextStyle(
                color: Color(0xFF263B35),
                fontSize: 15,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
          ),

          SizedBox(height: 10),

          Center(
            child: Text(
              'Style • Elegance • Confidence',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
                letterSpacing: 1,
              ),
            ),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}
