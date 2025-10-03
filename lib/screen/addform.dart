import 'package:flutter/material.dart';
import '../models/product.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  // State ตัวแปรเก็บข้อมูล
  String _name = '';
  String _detail = '';
  int _price = 0;

  ProductType _productType = ProductType.values.first;
  ProductPic _productPic = ProductPic.values.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มสินค้า iPhone"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ชื่อสินค้า
              TextFormField(
                maxLength: 30,
                decoration: const InputDecoration(
                  label: Text("ชื่อสินค้า", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "กรุณาป้อนชื่อสินค้า" : null,
                onSaved: (value) => _name = value!,
              ),

              const SizedBox(height: 20),

              // รายละเอียดสินค้า
              TextFormField(
                maxLength: 100,
                decoration: const InputDecoration(
                  label: Text("รายละเอียดสินค้า", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "กรุณาป้อนรายละเอียดสินค้า" : null,
                onSaved: (value) => _detail = value!,
              ),

              const SizedBox(height: 20),

              // ราคา
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  label: Text("ราคา (บาท)", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return "กรุณาป้อนราคา";
                  if (int.tryParse(value) == null) return "กรุณาป้อนตัวเลขเท่านั้น";
                  return null;
                },
                onSaved: (value) => _price = int.tryParse(value ?? '0') ?? 0,
              ),

              const SizedBox(height: 20),

              // Dropdown เลือกประเภทสินค้า
              DropdownButtonFormField<ProductType>(
                value: _productType,
                decoration: const InputDecoration(
                  label: Text("ประเภทสินค้า", style: TextStyle(fontSize: 20)),
                ),
                items: ProductType.values.map((key) {
                  return DropdownMenuItem(
                    value: key,
                    child: Text(key.label),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _productType = value!),
                onSaved: (value) => _productType = value!,
              ),

              const SizedBox(height: 20),

              // Dropdown เลือกรูปสินค้า
              DropdownButtonFormField<ProductPic>(
                value: _productPic,
                decoration: const InputDecoration(
                  label: Text("เลือกรูปภาพ", style: TextStyle(fontSize: 20)),
                ),
                items: ProductPic.values.map((pic) {
                  return DropdownMenuItem(
                    value: pic,
                    child: Row(
                      children: [
                        Image.asset(
                          pic.image,
                          width: 35,
                          height: 35,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.image_not_supported,
                                  size: 30, color: Colors.grey),
                        ),
                        const SizedBox(width: 10),
                        Text(pic.nameproduct, style: const TextStyle(fontSize: 18)),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _productPic = value!),
                onSaved: (value) => _productPic = value!,
              ),

              const SizedBox(height: 30),

              // ปุ่มบันทึก
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    emp.add(Product(
                      name: _name,
                      detail: _detail,
                      price: _price,
                      type: _productType,
                      productPic: _productPic,
                    ));

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text("เพิ่มสินค้าเรียบร้อย! ขณะนี้มี ${emp.length} รายการ")),
                    );

                    Navigator.pop(context); // กลับไปหน้า Item
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: const Text("บันทึก",
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
