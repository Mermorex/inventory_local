import 'package:flutter/material.dart';
import '../models/item.dart';
import '../utils/constants.dart';

class AddItemScreen extends StatefulWidget {
  final Function(Item) onAdd;

  const AddItemScreen({super.key, required this.onAdd});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _minStockController = TextEditingController(text: '5');

  // Default to the first category in your list (e.g., 'إلكترونيات')
  String _category = Categories.list.isNotEmpty
      ? Categories.list.first
      : 'غير مصنف';

  void _saveItem() {
    if (_formKey.currentState!.validate()) {
      final item = Item(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        quantity: int.parse(_quantityController.text),
        category: _category,
        price: double.parse(_priceController.text),
        description: _descriptionController.text,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        minStock: int.parse(_minStockController.text),
      );

      widget.onAdd(item);
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تمت إضافة المنتج بنجاح!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.black.withOpacity(0.3), // Dim background
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Card(
              elevation: 12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                padding: const EdgeInsets.all(32.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'إضافة منتج جديد',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'أدخل تفاصيل المنتج أدناه',
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.grey),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Scrollable content for smaller screens
                      Flexible(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Item Name
                              TextFormField(
                                controller: _nameController,
                                textDirection: TextDirection.rtl,
                                decoration: InputDecoration(
                                  labelText: 'اسم المنتج',
                                  labelStyle: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                  prefixIcon: const Icon(Icons.label_outline),
                                  filled: true,
                                  fillColor: Colors.grey.shade50,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'يرجى إدخال اسم المنتج';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),

                              // Category Dropdown
                              DropdownButtonFormField<String>(
                                value: _category,
                                decoration: InputDecoration(
                                  labelText: 'التصنيف',
                                  labelStyle: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.category_outlined,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey.shade50,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                items: Categories.list.map((category) {
                                  return DropdownMenuItem(
                                    value: category,
                                    child: Text(category),
                                  );
                                }).toList(),
                                onChanged: (value) =>
                                    setState(() => _category = value!),
                              ),
                              const SizedBox(height: 20),

                              // Quantity and Price Row
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: _quantityController,
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign
                                          .center, // Centered looks better for numbers
                                      decoration: InputDecoration(
                                        labelText: 'الكمية',
                                        labelStyle: TextStyle(
                                          color: Colors.grey.shade600,
                                        ),
                                        prefixIcon: const Icon(
                                          Icons.inventory_2_outlined,
                                        ),
                                        filled: true,
                                        fillColor: Colors.grey.shade50,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'مطلوب';
                                        }
                                        if (int.tryParse(value) == null) {
                                          return 'رقم غير صحيح';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _priceController,
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        labelText: 'السعر (دينار)',
                                        labelStyle: TextStyle(
                                          color: Colors.grey.shade600,
                                        ),
                                        prefixIcon: const Icon(
                                          Icons.attach_money,
                                        ),
                                        filled: true,
                                        fillColor: Colors.grey.shade50,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'مطلوب';
                                        }
                                        if (double.tryParse(value) == null) {
                                          return 'سعر غير صحيح';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),

                              // Minimum Stock Alert
                              TextFormField(
                                controller: _minStockController,
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  labelText: 'حد التنبيه للمخزون المنخفض',
                                  labelStyle: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.warning_amber_rounded,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey.shade50,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  helperText:
                                      'سيتم تنبيهك عند وصول الكمية لهذا الرقم',
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Description
                              TextFormField(
                                controller: _descriptionController,
                                textDirection: TextDirection.rtl,
                                maxLines: 3,
                                decoration: InputDecoration(
                                  labelText: 'الوصف',
                                  labelStyle: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.description_outlined,
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey.shade50,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  alignLabelWithHint: true,
                                ),
                              ),
                              const SizedBox(height: 32),
                            ],
                          ),
                        ),
                      ),

                      // Save Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton.icon(
                          onPressed: _saveItem,
                          icon: const Icon(
                            Icons.check_circle_outline,
                            size: 24,
                          ),
                          label: const Text(
                            'حفظ المنتج',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade700,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _minStockController.dispose();
    super.dispose();
  }
}
