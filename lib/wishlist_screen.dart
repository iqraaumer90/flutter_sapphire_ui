import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  bool isSaved = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4F0E8),

      appBar: AppBar(
        backgroundColor: Color(0xFFF4F0E8),
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Color(0xFF263B35)),
        ),
        title: Text(
          'MY WISHLIST',
          style: TextStyle(
            color: Color(0xFF263B35),
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Saved Styles',
              style: TextStyle(
                color: Color(0xFF263B35),
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 6),

            Text(
              isSaved ? '1 item saved for later' : '0 items saved',
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),

            SizedBox(height: 22),

            if (isSaved)
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Color(0xFFE5DED2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: Image.asset(
                            'assets/image.png',
                            width: double.infinity,
                            height: 340,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  isSaved = false;
                                });
                              },
                              icon: Icon(
                                Icons.favorite,
                                color: Color(0xFF263B35),
                                size: 22,
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF263B35),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'SAVED ITEM',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            'Embroidered Lawn Suit',
                            style: TextStyle(
                              color: Color(0xFF263B35),
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        Text(
                          'PKR 6,990',
                          style: TextStyle(
                            color: Color(0xFF9A7950),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    Row(
                      children: [
                        Icon(Icons.star, color: Color(0xFFC6A77A), size: 18),
                        Icon(Icons.star, color: Color(0xFFC6A77A), size: 18),
                        Icon(Icons.star, color: Color(0xFFC6A77A), size: 18),
                        Icon(Icons.star, color: Color(0xFFC6A77A), size: 18),
                        Icon(Icons.star, color: Color(0xFFC6A77A), size: 18),

                        SizedBox(width: 6),

                        Text(
                          '(5.0)',
                          style: TextStyle(color: Colors.black54, fontSize: 12),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      'A graceful ensemble featuring delicate embroidery and a timeless design.',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF263B35),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'ADD TO BAG',
                          style: TextStyle(
                            fontSize: 13,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 65,
                        color: Color(0xFF9A7950),
                      ),

                      SizedBox(height: 15),

                      Text(
                        'Your Wishlist is Empty',
                        style: TextStyle(
                          color: Color(0xFF263B35),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Save your favourite styles here.',
                        style: TextStyle(color: Colors.black54, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),

            Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Color(0xFF263B35),
                  side: BorderSide(color: Color(0xFF263B35)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  'CONTINUE SHOPPING',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),

            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
