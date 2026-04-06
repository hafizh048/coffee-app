import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee App',
      theme: ThemeData(
        primaryColor: Colors.brown,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Arial',
      ),
      home: OnboardingScreen(),
    );
  }
}

// ================= HALAMAN 1 =================
class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.brown.shade800, Colors.brown.shade400],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://images.unsplash.com/photo-1509042239860-f550ce710b93',
                height: 300,
              ),
              SizedBox(height: 20),
              Text(
                'Time for a coffee break...',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
              SizedBox(height: 10),
              Text(
                'Your daily dose of fresh brew delivered to your doorstep.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => HomeScreen()),
                  );
                },
                child: Text('Get Started'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ================= HALAMAN 2 =================
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text('Coffee Menu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          children: [
            coffeeCard(context),
            coffeeCard(context),
            coffeeCard(context),
            coffeeCard(context),
          ],
        ),
      ),
    );
  }

  Widget coffeeCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailScreen()),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.network(
                'https://images.unsplash.com/photo-1511920170033-f8396924c348',
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 10),
            Text('Cappuccino'),
            Text('\$4.53', style: TextStyle(color: Colors.orange)),
          ],
        ),
      ),
    );
  }
}

// ================= HALAMAN 3 =================
class DetailScreen extends StatefulWidget {
  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String size = 'M';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.brown),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                'https://images.unsplash.com/photo-1509042239860-f550ce710b93',
                height: 200,
              ),
            ),
            SizedBox(height: 20),
            Text('Espresso Coffee', style: TextStyle(fontSize: 22)),
            Text('Rating: 4.5'),
            SizedBox(height: 10),
            Text('Description'),
            Text(
                'A cappuccino is approximately 150 ml beverage with espresso and milk.'),
            SizedBox(height: 20),
            Text('Size'),
            Row(
              children: ['S', 'M', 'L'].map((s) {
                return Padding(
                  padding: const EdgeInsets.all(5),
                  child: ChoiceChip(
                    label: Text(s),
                    selected: size == s,
                    onSelected: (_) {
                      setState(() {
                        size = s;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
            Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {},
              child: Text('Buy Now'),
            )
          ],
        ),
      ),
    );
  }
}
