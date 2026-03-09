import 'package:flutter/material.dart';

void main() {
  runApp(const KiranaB2BApp());
}

class KiranaB2BApp extends StatelessWidget {
  const KiranaB2BApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kirana B2B Exchange',
      theme: ThemeData(primarySwatch: Colors.orange, useMaterial3: true),
      home: const LoginScreen(),
    );
  }
}

// -----------------------------------------------------------
// 1. LOGIN SCREEN (Pehla Page)
// -----------------------------------------------------------
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.store_mall_directory,
              size: 100,
              color: Colors.orange,
            ),
            const SizedBox(height: 20),
            const Text(
              "Kirana B2B Exchange",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const Text("Dukandaron ka apna network"),
            const SizedBox(height: 40),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Mobile Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                "Login Karein",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------
// 2. DASHBOARD SCREEN (Maal ki List)
// -----------------------------------------------------------
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ye sample data hai jo list mein dikhega
    final List<Map<String, String>> stockItems = [
      {
        "name": "Aashirvaad Atta 5kg",
        "price": "₹215",
        "shop": "Gupta Kirana",
        "qty": "10 bags",
      },
      {
        "name": "Fortune Oil 1L",
        "price": "₹140",
        "shop": "Verma Store",
        "qty": "24 bottles",
      },
      {
        "name": "Maggi 12-Pack",
        "price": "₹135",
        "shop": "Apna Bazaar",
        "qty": "5 boxes",
      },
      {
        "name": "Tata Tea 250g",
        "price": "₹90",
        "shop": "Saini General Store",
        "qty": "15 packets",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Bazaar - Excess Stock",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: stockItems.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: const Icon(
                Icons.inventory,
                color: Colors.orange,
                size: 40,
              ),
              title: Text(
                stockItems[index]['name']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                "Dukan: ${stockItems[index]['shop']}\nStock: ${stockItems[index]['qty']}",
              ),
              trailing: Text(
                stockItems[index]['price']!,
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddItemScreen()),
          );
        },
        label: const Text("Maal Add Karein"),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.orange,
      ),
    );
  }
}

// -----------------------------------------------------------
// 3. ADD ITEM SCREEN (Maal Upload karne wala Form)
// -----------------------------------------------------------
class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Naya Maal Upload Karein"),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Maal ki Jankari Bharein",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: "Item ka Naam",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            const TextField(
              decoration: InputDecoration(
                labelText: "Price (per unit)",
                border: OutlineInputBorder(),
                prefixText: "₹ ",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            const TextField(
              decoration: InputDecoration(
                labelText: "Kul Quantity (e.g. 10 Bags)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Aapka maal bazaar mein add ho gaya hai!"),
                  ),
                );
              },
              icon: const Icon(Icons.cloud_upload, color: Colors.white),
              label: const Text(
                "Bazaar mein Daalein",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 55),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
