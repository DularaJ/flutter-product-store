import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: MyHome(),
  ));
}

class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Store"),
        backgroundColor: const Color.fromARGB(255, 60, 249, 116),
        centerTitle: false,
        actions: [
          Icon(Icons.favorite_border),
          Container(width: 20, height: 20, color: Colors.transparent),
          Icon(Icons.shopping_cart),
          Container(width: 15, height: 15, color: Colors.transparent),
        ],
      ),
      body: MyAppBody(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class MyAppBody extends StatelessWidget {
  const MyAppBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // First Product
          Expanded(
            child: Column(
              children: [
                Container(height: 10, color: Colors.transparent),
                
                // Product Image
                Container(
                  width: 200,
                  height: 150,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image(
                      image: AssetImage("assets/headphone.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                
                Container(height: 8, color: Colors.transparent),
                
                // Product Name
                Text(
                  "Wireless Headphones",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                // Rating Stars Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star_half, color: Colors.amber, size: 18),
                    Container(width: 10, height: 10, color: Colors.transparent),
                    Text("4.5", style: TextStyle(fontSize: 16)),
                  ],
                ),
                
                Container(height: 8, color: Colors.transparent),
                
                // Price Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "\$99",
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(width: 5, height: 5, color: Colors.transparent),
                    Text(
                      "\$149",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                Container(
                  color: Colors.red,
                  padding: EdgeInsets.all(2),
                  child: Text(
                    "33% OFF",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
                
                Container(height: 10, color: Colors.transparent),
                
                Text(
                  "Colors",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                // Colors Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      color: Colors.black,
                    ),
                    Container(width: 10, height: 5, color: Colors.transparent),
                    Container(
                      width: 25,
                      height: 25,
                      color: Colors.blue,
                    ),
                    Container(width: 10, height: 5, color: Colors.transparent),
                    Container(
                      width: 25,
                      height: 25,
                      color: Colors.red,
                    ),
                  ],
                ),
                
                Container(height: 10, color: Colors.transparent),
                
                Text(
                  "Features",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                // Icons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.bluetooth, size: 30, color: Colors.blue),
                        Text("BT", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    Container(width: 10, height: 0, color: Colors.transparent),
                    Column(
                      children: [
                        Icon(Icons.battery_full, size: 30, color: Colors.green),
                        Text("30hr", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    Container(width: 10, height: 10, color: Colors.transparent),
                    Column(
                      children: [
                        Icon(Icons.mic_off, size: 30, color: Colors.orange),
                        Text("NC", style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
                
                Container(height: 10, color: Colors.transparent),
                
                // Buttons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.favorite_border, size: 20),
                          Container(width: 3, height: 3, color: Colors.transparent),
                          Text("Like", style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                    Container(width: 5, height: 5, color: Colors.transparent),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.shopping_cart, size: 20),
                          Container(width: 3, height: 3, color: Colors.transparent),
                          Text("Cart", style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(height: 10, color: Colors.transparent),
              ],
            ),
          ),
          
          // Second Product
          Expanded(
            child: Column(
              children: [
                Container(height: 10, color: Colors.transparent),
                
                // Product Image
                Container(
                  width: 200,
                  height: 150,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image(
                      image: AssetImage("assets/watch.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                
                Container(height: 8, color: Colors.transparent),
                
                // Product Name
                Text(
                  "Smart Watch Ultra",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                // Rating Stars Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star, color: Colors.amber, size: 18),
                    Icon(Icons.star_half, color: Colors.amber, size: 18),
                    Container(width: 3, height: 3, color: Colors.transparent),
                    Text("4.5", style: TextStyle(fontSize: 16)),
                  ],
                ),
                
                Container(height: 8, color: Colors.transparent),
                
                // Price Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "\$249",
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(width: 5, height: 5, color: Colors.transparent),
                    Text(
                      "\$349",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                Container(
                  color: Colors.red,
                  padding: EdgeInsets.all(2),
                  child: Text(
                    "29% OFF",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
                
                Container(height: 10, color: Colors.transparent),
                
                Text(
                  "Colors",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                // Colors Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 25,
                      height: 25,
                      color: Colors.black,
                    ),
                    Container(width: 5, height: 5, color: Colors.transparent),
                    Container(
                      width: 25,
                      height: 25,
                      color: Colors.blue,
                    ),
                    Container(width: 5, height: 5, color: Colors.transparent),
                    Container(
                      width: 25,
                      height: 25,
                      color: Colors.red,
                    ),
                  ],
                ),
                
                Container(height: 10, color: Colors.transparent),
                
                Text(
                  "Features",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                
                Container(height: 5, color: Colors.transparent),
                
                // Icons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.bluetooth, size: 30, color: Colors.blue),
                        Text("BT", style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    Container(width: 10, height: 10, color: Colors.transparent),
                    Column(
                      children: [
                        Icon(Icons.battery_full, size: 30, color: Colors.green),
                        Text("30hr", style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    Container(width: 10, height: 10, color: Colors.transparent),
                    Column(
                      children: [
                        Icon(Icons.mic_off, size: 30, color: Colors.orange),
                        Text("NC", style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ],
                ),
                
                Container(height: 10, color: Colors.transparent),
                
                // Buttons Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.favorite_border, size: 20),
                          Container(width: 3, height: 3, color: Colors.transparent),
                          Text("Like", style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                    Container(width: 5, height: 5, color: Colors.transparent),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.shopping_cart, size: 20),
                          Container(width: 3, height: 3, color: Colors.transparent),
                          Text("Cart", style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                  ],
                ),
                Container(height: 10, color: Colors.transparent),
              ],
            ),
          ),
        ],
      ),
    );
  }
}