import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl; // 1. Prefix 'intl'
import 'dart:ui' as ui; // 2. Import the core engine and prefix it 'ui'
import '../models/item.dart';
import '../utils/constants.dart';

class ItemDetailScreen extends StatefulWidget {
  final Item item;
  final Function(Item) onUpdate;
  final Function(String) onDelete;

  const ItemDetailScreen({
    super.key,
    required this.item,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  late Item _item;
  bool _isEditing = false;

  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _item = widget.item;
    _nameController.text = _item.name;
    _quantityController.text = _item.quantity.toString();
    _priceController.text = _item.price.toString();
  }

  void _toggleEdit() {
    setState(() {
      if (_isEditing) {
        _nameController.text = _item.name;
        _quantityController.text = _item.quantity.toString();
        _priceController.text = _item.price.toString();
      }
      _isEditing = !_isEditing;
    });
  }

  void _saveChanges() {
    final updatedItem = Item(
      id: _item.id,
      name: _nameController.text,
      quantity: int.parse(_quantityController.text),
      category: _item.category,
      price: double.parse(_priceController.text),
      description: _item.description,
      createdAt: _item.createdAt,
      updatedAt: DateTime.now(),
      minStock: _item.minStock,
    );

    widget.onUpdate(updatedItem);
    setState(() {
      _item = updatedItem;
      _isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم تحديث المنتج بنجاح!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: ui
            .TextDirection
            .rtl, // <--- 3. Use ui. prefix to force Engine's TextDirection
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.warning_rounded, color: Colors.red),
              SizedBox(width: 12),
              Text('حذف المنتج؟'),
            ],
          ),
          content: Text('هل أنت متأكد من أنك تريد حذف "${_item.name}"؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                widget.onDelete(_item.id);
                Navigator.pop(context);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تم حذف المنتج'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text(
                'نعم، احذف',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _quickUpdateQuantity(int change) {
    final newQuantity = _item.quantity + change;
    if (newQuantity < 0) return;

    final updatedItem = Item(
      id: _item.id,
      name: _item.name,
      quantity: newQuantity,
      category: _item.category,
      price: _item.price,
      description: _item.description,
      createdAt: _item.createdAt,
      updatedAt: DateTime.now(),
      minStock: _item.minStock,
    );

    widget.onUpdate(updatedItem);
    setState(() => _item = updatedItem);
  }

  String _formatDate(DateTime date) {
    try {
      return intl.DateFormat('d MMMM, y', 'ar').format(date);
    } catch (e) {
      return '${date.day}-${date.month}-${date.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.rtl, // <--- Use ui. prefix
      child: Scaffold(
        backgroundColor: Colors.black.withOpacity(0.3),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Card(
              elevation: 15,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'تفاصيل المنتج',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: _item.isLowStock
                                  ? Colors.red.shade50
                                  : Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              Categories.getIcon(_item.category),
                              size: 40,
                              color: _item.isLowStock
                                  ? Colors.red
                                  : Colors.blue,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_isEditing)
                                  TextField(
                                    controller: _nameController,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    decoration: const InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      border: OutlineInputBorder(),
                                    ),
                                  )
                                else
                                  Text(
                                    _item.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                const SizedBox(height: 8),
                                Chip(
                                  label: Text(_item.category),
                                  backgroundColor: Colors.grey.shade200,
                                  side: BorderSide.none,
                                  avatar: Icon(
                                    Categories.getIcon(_item.category),
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      if (!_isEditing) ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                'تحديث سريع للمخزون',
                                style: TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildQuickBtn(-10, '-10'),
                                  _buildQuickBtn(-1, '-1'),
                                  Text(
                                    '${_item.quantity}',
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                    ),
                                  ),
                                  _buildQuickBtn(1, '+1'),
                                  _buildQuickBtn(10, '+10'),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],

                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailCard(
                              label: 'سعر الوحدة',
                              value: _isEditing
                                  ? _buildEditingField(
                                      _priceController,
                                      TextInputType.number,
                                    )
                                  : '${_item.price.toStringAsFixed(2)} دينار',
                              icon: Icons.attach_money,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: _buildDetailCard(
                              label: 'القيمة الإجمالية',
                              value:
                                  '${_item.totalValue.toStringAsFixed(2)} دينار',
                              icon: Icons.account_balance_wallet,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailCard(
                              label: 'الكمية الحالية',
                              value: _isEditing
                                  ? _buildEditingField(
                                      _quantityController,
                                      TextInputType.number,
                                    )
                                  : '${_item.quantity}',
                              icon: Icons.inventory,
                              color: Colors.orange,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: _buildDetailCard(
                              label: 'حد التنبيه',
                              value: '${_item.minStock}',
                              icon: Icons.notifications_active,
                              color: Colors.red.shade300,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today,
                                  size: 18,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'تاريخ الإنشاء:',
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _formatDate(_item.createdAt),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.update,
                                  size: 18,
                                  color: Colors.grey,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'آخر تحديث:',
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _formatDate(_item.updatedAt),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      if (_item.description != null &&
                          _item.description!.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'الوصف',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Text(_item.description!),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),

                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _confirmDelete,
                              icon: const Icon(Icons.delete_outline),
                              label: const Text('حذف'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.red,
                                side: BorderSide(color: Colors.red.shade200),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _isEditing
                                  ? _saveChanges
                                  : _toggleEdit,
                              icon: Icon(_isEditing ? Icons.save : Icons.edit),
                              label: Text(
                                _isEditing ? 'حفظ التعديلات' : 'تعديل',
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _isEditing
                                    ? Colors.green
                                    : Colors.blue.shade700,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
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

  Widget _buildQuickBtn(int val, String label) {
    return InkWell(
      onTap: () => _quickUpdateQuantity(val),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: val > 0 ? Colors.green : Colors.red,
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard({
    required String label,
    required dynamic value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                if (value is Widget)
                  value
                else
                  Text(
                    value.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditingField(
    TextEditingController controller,
    TextInputType type,
  ) {
    return TextField(
      controller: controller,
      keyboardType: type,
      textAlign: TextAlign.center,
      decoration: const InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        border: OutlineInputBorder(),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }
}
