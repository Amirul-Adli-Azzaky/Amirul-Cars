import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> cars = [
      {'name': 'Toyota Fortuner GR Sport', 'price': 'Rp 600.000.000', 'type': 'SUV'},
      {'name': 'Honda Civic Type R', 'price': 'Rp 1.400.000.000', 'type': 'Sedan'},
      {'name': 'Mitsubishi Pajero Sport', 'price': 'Rp 580.000.000', 'type': 'SUV'},
      {'name': 'Hyundai Ioniq 5', 'price': 'Rp 750.000.000', 'type': 'Listrik'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Amirul Cars', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Kategori Pilihan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            // ListView Horizontal (Materi 5)
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildCategoryChip('Semua'),
                  _buildCategoryChip('SUV'),
                  _buildCategoryChip('Sedan'),
                  _buildCategoryChip('Sport'),
                  _buildCategoryChip('Listrik'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Rekomendasi Mobil', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            // ListView Builder (Materi 5)
            Expanded(
              child: ListView.builder(
                itemCount: cars.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(15),
                      leading: const Icon(Icons.directions_car, size: 50, color: Colors.blueGrey),
                      title: Text(cars[index]['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${cars[index]['type']} \n${cars[index]['price']}'),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey[900]),
                        onPressed: () {},
                        child: const Text('Beli', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.blueGrey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(label, style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}