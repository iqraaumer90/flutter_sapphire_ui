import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int quantity = 1;
  bool isInCart = true;

  int price = 6990;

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
          'MY BAG',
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
              'Shopping Bag',
              style: TextStyle(
                color: Color(0xFF263B35),
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 6),

            Text(
              isInCart ? '1 item in your bag' : '0 items in your bag',
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),

            SizedBox(height: 22),

            if (isInCart)
              Expanded(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Color(0xFFE5DED2)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/image.png',
                              width: 115,
                              height: 155,
                              fit: BoxFit.cover,
                            ),
                          ),

                          SizedBox(width: 13),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Embroidered Lawn Suit',
                                        style: TextStyle(
                                          color: Color(0xFF263B35),
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              backgroundColor: Color(
                                                0xFFF4F0E8,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                              ),
                                              title: Text(
                                                'Remove Item?',
                                                style: TextStyle(
                                                  color: Color(0xFF263B35),
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              content: Text(
                                                'Are you sure you want to remove this item from your bag?',
                                                style: TextStyle(
                                                  color: Colors.black54,
                                                ),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Text(
                                                    'CANCEL',
                                                    style: TextStyle(
                                                      color: Color(0xFF263B35),
                                                    ),
                                                  ),
                                                ),

                                                ElevatedButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      isInCart = false;
                                                    });

                                                    Navigator.pop(context);

                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'Item removed from your bag',
                                                        ),
                                                        backgroundColor: Color(
                                                          0xFF263B35,
                                                        ),
                                                        behavior:
                                                            SnackBarBehavior
                                                                .floating,
                                                      ),
                                                    );
                                                  },
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                        backgroundColor: Color(
                                                          0xFF263B35,
                                                        ),
                                                        foregroundColor:
                                                            Colors.white,
                                                      ),
                                                  child: Text('REMOVE'),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                      icon: Icon(
                                        Icons.delete_outline,
                                        color: Color(0xFF9A7950),
                                      ),
                                    ),
                                  ],
                                ),

                                SizedBox(height: 5),

                                Text(
                                  'PKR 6,990',
                                  style: TextStyle(
                                    color: Color(0xFF9A7950),
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 15),

                                Text(
                                  'Quantity',
                                  style: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 12,
                                  ),
                                ),

                                SizedBox(height: 7),

                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        if (quantity > 1) {
                                          setState(() {
                                            quantity--;
                                          });

                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Quantity decreased',
                                              ),
                                              backgroundColor: Color(
                                                0xFF263B35,
                                              ),
                                              behavior:
                                                  SnackBarBehavior.floating,
                                            ),
                                          );
                                        }
                                      },
                                      icon: Icon(Icons.remove_circle_outline),
                                      color: Color(0xFF263B35),
                                    ),

                                    Text(
                                      '$quantity',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          quantity++;
                                        });

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text('Quantity increased'),
                                            backgroundColor: Color(0xFF263B35),
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      },
                                      icon: Icon(Icons.add_circle_outline),
                                      color: Color(0xFF263B35),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Spacer(),

                    Container(
                      padding: EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subtotal',
                                style: TextStyle(color: Colors.black54),
                              ),
                              Text('PKR ${price * quantity}'),
                            ],
                          ),

                          SizedBox(height: 12),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Delivery',
                                style: TextStyle(color: Colors.black54),
                              ),
                              Text(
                                'FREE',
                                style: TextStyle(
                                  color: Color(0xFF263B35),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          Divider(height: 25, color: Color(0xFFE5DED2)),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total Amount',
                                style: TextStyle(
                                  color: Color(0xFF263B35),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'PKR ${price * quantity}',
                                style: TextStyle(
                                  color: Color(0xFF9A7950),
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                backgroundColor: Color(0xFFF4F0E8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                title: Text(
                                  'Confirm Order',
                                  style: TextStyle(
                                    color: Color(0xFF263B35),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                content: Text(
                                  'Your total amount is PKR ${price * quantity}. Would you like to proceed?',
                                  style: TextStyle(color: Colors.black54),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      'CANCEL',
                                      style: TextStyle(
                                        color: Color(0xFF263B35),
                                      ),
                                    ),
                                  ),

                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(context);

                                      setState(() {
                                        isInCart = false;
                                      });

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Your order has been confirmed!',
                                          ),
                                          backgroundColor: Color(0xFF263B35),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xFF263B35),
                                      foregroundColor: Colors.white,
                                    ),
                                    child: Text('CONFIRM'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF263B35),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          'PROCEED TO CHECKOUT',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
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
                        Icons.shopping_bag_outlined,
                        size: 65,
                        color: Color(0xFF9A7950),
                      ),

                      SizedBox(height: 15),

                      Text(
                        'Your Bag is Empty',
                        style: TextStyle(
                          color: Color(0xFF263B35),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Add your favourite styles to your bag.',
                        style: TextStyle(color: Colors.black54, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),

            SizedBox(height: 15),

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
