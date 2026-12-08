import 'package:flutter/material.dart';

class NewArrivalsScreen extends StatefulWidget {
  const NewArrivalsScreen({super.key});

  @override
  State<NewArrivalsScreen> createState() => _NewArrivalsScreenState();
}

class _NewArrivalsScreenState extends State<NewArrivalsScreen> {
  List<bool> isFavorite = [false, false, false, false];

  List<Map<String, dynamic>> products = [
    {
      'name': 'Emerald Embroidered Suit',
      'price': 'PKR 8,990',
      'image': 'assets/emarld_dress.png',
      'rating': '4.9',
    },
    {
      'name': 'Pink Luxury Ensemble',
      'price': 'PKR 7,490',
      'image': 'assets/pink_dress.png',
      'rating': '4.8',
    },
    {
      'name': 'Navy Blue Formal Suit',
      'price': 'PKR 12,990',
      'image': 'assets/navy_blue_dress.png',
      'rating': '5.0',
    },
    {
      'name': 'Pastel Summer Collection',
      'price': 'PKR 6,990',
      'image': 'assets/summer_dress.png',
      'rating': '4.7',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F0E8),

      appBar: AppBar(
        backgroundColor: Color(0xFFF4F0E8),
        elevation: 0,
        iconTheme: IconThemeData(color: Color(0xFF263B35)),
        title: Text(
          'NEW ARRIVALS',
          style: TextStyle(
            color: Color(0xFF263B35),
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(18, 12, 18, 5),
            child: Text(
              'Fresh From Sapphire',
              style: TextStyle(
                color: Color(0xFF263B35),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              'Discover the latest styles made for you.',
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'LATEST COLLECTION',
                  style: TextStyle(
                    color: Color(0xFF263B35),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),

                Text(
                  '04 PRODUCTS',
                  style: TextStyle(
                    color: Color(0xFF9A7950),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 14),

          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 20),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 18,
                childAspectRatio: 0.53,
              ),
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFFE8E0D4)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(15),
                              ),
                              child: Image.asset(
                                products[index]['image'],
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            Positioned(
                              top: 10,
                              left: 9,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFF263B35),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Text(
                                  'NEW',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ),

                            Positioned(
                              top: 7,
                              right: 7,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isFavorite[index] = !isFavorite[index];
                                    });
                                  },
                                  icon: Icon(
                                    isFavorite[index]
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFavorite[index]
                                        ? Colors.red
                                        : Color(0xFF263B35),
                                    size: 19,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.fromLTRB(9, 10, 9, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              products[index]['name'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Color(0xFF263B35),
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 7),

                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Color(0xFFC6A77A),
                                  size: 15,
                                ),

                                SizedBox(width: 3),

                                Text(
                                  products[index]['rating'],
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 7),

                            Text(
                              products[index]['price'],
                              style: TextStyle(
                                color: Color(0xFF9A7950),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 10),

                            SizedBox(
                              width: double.infinity,
                              height: 35,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF263B35),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'VIEW PRODUCT',
                                  style: TextStyle(
                                    fontSize: 10,
                                    letterSpacing: 1,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
