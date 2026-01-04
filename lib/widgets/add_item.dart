import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cyber_shield/provider/vault_provider.dart';

class AddItemDialog extends StatefulWidget {
  const AddItemDialog({super.key});

  @override
  State<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _notesController = TextEditingController();
  final _categoryController = TextEditingController();
  
  bool _isPasswordVisible = false;
  String _selectedType = 'Password';
  
  final List<String> _itemTypes = ['Password', 'Secure Note', 'WiFi', 'Bank'];
  final List<String> _categories = ['Personal', 'Work', 'Finance', 'Social', 'Entertainment', 'Other'];
  
  @override
  void dispose() {
    _titleController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _notesController.dispose();
    _categoryController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Add Secure Item',
                    style: TextStyle(
                      color: Color(0xFFE0E0FF),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close,
                      color: Color(0xFFA0A0C0),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              Text(
                'Item Type',
                style: TextStyle(
                  color: Color(0xFFA0A0C0),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              
              Wrap(
                spacing: 10,
                children: _itemTypes.map((type) {
                  final isSelected = _selectedType == type;
                  return ChoiceChip(
                    label: Text(type),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedType = type),
                    selectedColor: Color(0xFF9D4EDD),
                    backgroundColor: Color(0xFF12121F),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Color(0xFFE0E0FF),
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 20),
              
              TextFormField(
                controller: _titleController,
                style: TextStyle(color: Color(0xFFE0E0FF)),
                decoration: InputDecoration(
                  labelText: 'Title *',
                  labelStyle: TextStyle(color: Color(0xFFA0A0C0)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFA0A0C0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFF00D4FF)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Title is required';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 15),
              
              if (_selectedType != 'Secure Note')
              TextFormField(
                controller: _usernameController,
                style: TextStyle(color: Color(0xFFE0E0FF)),
                decoration: InputDecoration(
                  labelText: 'Username/Email',
                  labelStyle: TextStyle(color: Color(0xFFA0A0C0)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFA0A0C0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFF00D4FF)),
                  ),
                ),
              ),
              
              if (_selectedType != 'Secure Note') const SizedBox(height: 15),
              
              if (_selectedType == 'Password' || _selectedType == 'Bank' || _selectedType == 'WiFi')
              TextFormField(
                controller: _passwordController,
                style: TextStyle(color: Color(0xFFE0E0FF)),
                obscureText: !_isPasswordVisible,
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: TextStyle(color: Color(0xFFA0A0C0)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFA0A0C0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFF00D4FF)),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                      color: Color(0xFFA0A0C0),
                    ),
                  ),
                ),
              ),
              
              if (_selectedType == 'Password' || _selectedType == 'Bank' || _selectedType == 'WiFi') 
                const SizedBox(height: 15),
              
              DropdownButtonFormField<String>(
                initialValue: _categories.first,
                onChanged: (value) => _categoryController.text = value ?? 'Personal',
                style: TextStyle(color: Color(0xFFE0E0FF)),
                decoration: InputDecoration(
                  labelText: 'Category',
                  labelStyle: TextStyle(color: Color(0xFFA0A0C0)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFA0A0C0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFF00D4FF)),
                  ),
                ),
                items: _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 15),
              
              TextFormField(
                controller: _notesController,
                style: TextStyle(color: Color(0xFFE0E0FF)),
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Notes',
                  labelStyle: TextStyle(color: Color(0xFFA0A0C0)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFA0A0C0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFF00D4FF)),
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF12121F),
                        foregroundColor: Color(0xFFE0E0FF),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveItem,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF9D4EDD),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _saveItem() async {
    if (_formKey.currentState!.validate()) {
      final vaultProvider = Provider.of<VaultProvider>(context, listen: false);
      
      try {
        await vaultProvider.addItem(
          title: _titleController.text,
          username: _usernameController.text.isNotEmpty ? _usernameController.text : null,
          password: _passwordController.text.isNotEmpty ? _passwordController.text : null,
          notes: _notesController.text.isNotEmpty ? _notesController.text : null,
          category: _categoryController.text.isNotEmpty ? _categoryController.text : 'Personal',
        );
        
        Navigator.pop(context);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('"${_titleController.text}" added to vault'),
            backgroundColor: Color(0xFF00FF9D),
            behavior: SnackBarBehavior.floating,
          ),
        );
        
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Color(0xFFFF375F),
          ),
        );
      }
    }
  }
}