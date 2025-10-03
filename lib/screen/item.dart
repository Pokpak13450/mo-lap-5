import 'package:flutter/material.dart';
import '../models/product.dart'; // แก้จาก foodmenu.dart เป็น product.dart
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการสินค้า iPhone'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          // รายการสินค้า
          Expanded(
            child: ListView.builder(
              itemCount: emp.length,
              itemBuilder: (context, index) {
                final product = emp[index];

                final List<Color> colors = [
                  Colors.lightBlue.shade100,
                  Colors.green.shade100,
                  Colors.pink.shade100,
                  Colors.orange.shade100,
                  Colors.amber.shade100,
                ];
                final bg = colors[index % colors.length];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  elevation: 4,
                  color: bg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // รูปสินค้า
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            product.productPic.image,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) =>
                                const Icon(Icons.phone_iphone, size: 48, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 14),
                        // รายละเอียดสินค้า
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text('ประเภท : ${product.type.label}'),
                              Text('รายละเอียด : ${product.detail}'),
                              const SizedBox(height: 6),
                              Text(
                                'ราคา : ${product.price} บาท',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ปุ่ม Add
          SizedBox(
            width: 100,
            height: 80,
            child: IconButton(
              icon: const Icon(Icons.add, size: 40, color: Colors.amber),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddForm()),
                );
                setState(() {}); // รีเฟรชเมื่อกลับมาจากหน้าเพิ่มสินค้า
              },
            ),
          ),
        ],
      ),
    );
  }
}
