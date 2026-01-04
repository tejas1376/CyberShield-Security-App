import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:cyber_shield/models/vault_item.dart';
import 'package:cyber_shield/services/encryption_service.dart';

class VaultProvider with ChangeNotifier {
  final EncryptionService _encryptionService = EncryptionService();
  late Box<VaultItem> _vaultBox;
  
  List<VaultItem> _items = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  
  List<VaultItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  
  List<VaultItem> get filteredItems {
    var filtered = _items;
    
    if (_selectedCategory != 'All') {
      filtered = filtered.where((item) => item.category == _selectedCategory).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((item) {
        return item.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               (item.username?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false) ||
               (item.notes?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
      }).toList();
    }
    
    return filtered;
  }
  
  List<String> get categories {
    final allCategories = _items.map((item) => item.category).whereType<String>().toSet().toList();
    allCategories.sort();
    return ['All', ...allCategories];
  }
  
  int get totalItems => _items.length;
  int get passwordsCount => _items.where((item) => item.password != null).length;
  int get notesCount => _items.where((item) => item.notes != null && item.password == null).length;
  
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      debugPrint('Initializing encrypted vault...');
      
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(VaultItemAdapter());
        debugPrint('VaultItemAdapter registered');
      }
      
      final cipher = await _encryptionService.getHiveCipher();
      
      _vaultBox = await Hive.openBox<VaultItem>(
        'vault',
        encryptionCipher: cipher,
      );
      
      await _loadItems();
      debugPrint('Vault initialized with ${_items.length} items');
      
    } catch (e) {
      _errorMessage = 'Failed to initialize vault: $e';
      debugPrint('Vault initialization error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> _loadItems() async {
    _items = _vaultBox.values.toList();
    _items.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }
  
  Future<void> addItem({
    required String title,
    String? username,
    String? password,
    String? notes,
    String? category,
  }) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final newItem = VaultItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        username: username,
        password: password,
        notes: notes,
        category: category,
      );
      
      await _vaultBox.put(newItem.id, newItem);
      await _loadItems();
      
      debugPrint('Item added: $title');
      _errorMessage = null;
      
    } catch (e) {
      _errorMessage = 'Failed to add item: $e';
      debugPrint('Error adding item: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> updateItem(VaultItem updatedItem) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await _vaultBox.put(updatedItem.id, updatedItem);
      await _loadItems();
      
      debugPrint('Item updated: ${updatedItem.title}');
      _errorMessage = null;
      
    } catch (e) {
      _errorMessage = 'Failed to update item: $e';
      debugPrint('Error updating item: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> deleteItem(String itemId) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await _vaultBox.delete(itemId);
      await _loadItems();
      
      debugPrint('Item deleted');
      _errorMessage = null;
      
    } catch (e) {
      _errorMessage = 'Failed to delete item: $e';
      debugPrint('Error deleting item: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void search(String query) {
    _searchQuery = query;
    notifyListeners();
  }
  
  void filterByCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
  
  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = 'All';
    notifyListeners();
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
  
  Future<void> importDummyData() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final dummyItems = [
        VaultItem(
          id: '1',
          title: 'Gmail Account',
          username: 'user@gmail.com',
          password: 'StrongPass123!',
          category: 'Email',
          notes: 'Personal email account',
        ),
        VaultItem(
          id: '2',
          title: 'Bank Login',
          username: 'john_doe',
          password: 'BankPass456!',
          category: 'Finance',
          notes: 'Primary checking account',
        ),
        VaultItem(
          id: '3',
          title: 'WiFi Password',
          password: 'HomeNetwork2024',
          category: 'Network',
          notes: 'Home WiFi password',
        ),
        VaultItem(
          id: '4',
          title: 'Secure Note',
          notes: 'Important reminder: Update all passwords quarterly',
          category: 'Notes',
        ),
        VaultItem(
          id: '5',
          title: 'Netflix',
          username: 'family@email.com',
          password: 'StreamPass789!',
          category: 'Entertainment',
        ),
      ];
      
      for (final item in dummyItems) {
        await _vaultBox.put(item.id, item);
      }
      
      await _loadItems();
      debugPrint('Dummy data imported: ${dummyItems.length} items');
      
    } catch (e) {
      _errorMessage = 'Failed to import dummy data: $e';
      debugPrint('Error importing dummy data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> clearAll() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      await _vaultBox.clear();
      await _loadItems();
      
      debugPrint('All vault data cleared');
      _errorMessage = null;
      
    } catch (e) {
      _errorMessage = 'Failed to clear vault: $e';
      debugPrint('Error clearing vault: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}