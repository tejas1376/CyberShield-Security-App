import 'package:cyber_shield/models/vault_item.dart';
import 'package:cyber_shield/pages/auth_page.dart';
import 'package:cyber_shield/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cyber_shield/provider/vault_provider.dart';
import 'package:cyber_shield/widgets/vault_item_card.dart';
import 'package:cyber_shield/widgets/add_item.dart';

class VaultScreen extends StatefulWidget {
  const VaultScreen({super.key});

  @override
  State<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
  
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final vaultProvider = Provider.of<VaultProvider>(context, listen: false);
      vaultProvider.initialize();
    });
  }
  
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {

    final authProvider = Provider.of<AuthProvider>(context);
    if (authProvider.isLocked) {
      return AuthPage(
        onAuthenticated: () {

        }
      );
    }

    final vaultProvider = Provider.of<VaultProvider>(context);
    
    return Scaffold(
      backgroundColor: Color(0xFF12121F),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Color(0xFF12121F),
              ),
              child: Row(
                children: [
                  Text(
                    'SECURE VAULT',
                    style: TextStyle(
                      color: Color(0xFFE0E0FF),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF9D4EDD),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: IconButton(
                      onPressed: () => _showStatsDialog(context, vaultProvider),
                      icon: Icon(
                        Icons.analytics_outlined,
                        color: Colors.white,
                      ),
                      tooltip: 'Vault Statistics',
                    ),
                  ),
                  
                  const SizedBox(width: 10),
                  
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF9D4EDD),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: IconButton(
                      onPressed: () => _showAddItemDialog(context),
                      icon: Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 28,
                      ),
                      tooltip: 'Add Item',
                    ),
                  ),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Color(0xFF00D4FF)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: vaultProvider.search,
                        style: TextStyle(color: Color(0xFFE0E0FF)),
                        decoration: InputDecoration(
                          hintText: 'Search vault...',
                          hintStyle: TextStyle(color: Color(0xFFA0A0C0)),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Color(0xFFA0A0C0),
                          ),
                        ),
                      ),
                    ),
                    if (_searchController.text.isNotEmpty)
                      IconButton(
                        onPressed: () {
                          _searchController.clear();
                          vaultProvider.search('');
                        },
                        icon: Icon(
                          Icons.clear,
                          color: Color(0xFFA0A0C0),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            
            Expanded(
              child: _buildItemsList(vaultProvider),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildItemsList(VaultProvider vaultProvider) {
    if (vaultProvider.isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF00D4FF)),
            const SizedBox(height: 20),
            Text(
              'Loading secure vault...',
              style: TextStyle(color: Color(0xFFA0A0C0)),
            ),
          ],
        ),
      );
    }
    
    if (vaultProvider.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 60,
                color: Color(0xFFFF375F),
              ),
              const SizedBox(height: 20),
              Text(
                'Error loading vault',
                style: TextStyle(
                  color: Color(0xFFE0E0FF),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                vaultProvider.errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFA0A0C0)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: vaultProvider.initialize,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF00D4FF),
                  foregroundColor: Colors.black,
                ),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    
    if (vaultProvider.filteredItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock_outline,
              size: 80,
              color: Color(0xFFA0A0C0),
            ),
            const SizedBox(height: 20),
            Text(
              _searchController.text.isEmpty
                  ? 'Your vault is empty'
                  : 'No items found',
              style: TextStyle(
                color: Color(0xFFE0E0FF),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _searchController.text.isEmpty
                  ? 'Tap + to add your first secure item'
                  : 'Try a different search term',
              style: TextStyle(color: Color(0xFFA0A0C0)),
            ),
            if (_searchController.text.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: ElevatedButton(
                  onPressed: () => vaultProvider.importDummyData(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1A1A2E),
                    foregroundColor: Color(0xFFE0E0FF),
                    side: BorderSide(color: Color(0xFF00D4FF)),
                  ),
                  child: const Text('Import Sample Data'),
                ),
              ),
          ],
        ),
      );
    }
    
    return RefreshIndicator(
      onRefresh: () async => vaultProvider.initialize(),
      backgroundColor: Color(0xFF12121F),
      color: Color(0xFF00D4FF),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        itemCount: vaultProvider.filteredItems.length,
        itemBuilder: (context, index) {
          final item = vaultProvider.filteredItems[index];
          return VaultItemCard(
            item: item,
            onTap: () => _showItemDetails(context, item, vaultProvider),
            onDelete: () => _deleteItem(context, item, vaultProvider),
          );
        },
      ),
    );
  }
  
  void _showAddItemDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddItemDialog(),
    );
  }
  
  void _showItemDetails(BuildContext context, VaultItem item, VaultProvider vaultProvider) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return _ItemDetailsModal(
          item: item,
          vaultProvider: vaultProvider,
        );
      },
    );
  }
  
  void _deleteItem(BuildContext context, VaultItem item, VaultProvider vaultProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF1A1A2E),
        title: Text(
          'Delete Item',
          style: TextStyle(color: Color(0xFFE0E0FF)),
        ),
        content: Text(
          'Are you sure you want to delete "${item.title}"?',
          style: TextStyle(color: Color(0xFFA0A0C0)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Color(0xFFA0A0C0)),
            ),
          ),
          TextButton(
            onPressed: () {
              vaultProvider.deleteItem(item.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Deleted "${item.title}"'),
                  backgroundColor: Color(0xFF12121F),
                ),
              );
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Color(0xFFFF375F)),
            ),
          ),
        ],
      ),
    );
  }
  
  void _showStatsDialog(BuildContext context, VaultProvider vaultProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF1A1A2E),
        title: Text(
          'Vault Statistics',
          style: TextStyle(color: Color(0xFFE0E0FF)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatRow('Total Items', vaultProvider.totalItems.toString()),
            _buildStatRow('Passwords', vaultProvider.passwordsCount.toString()),
            _buildStatRow('Secure Notes', vaultProvider.notesCount.toString()),
            _buildStatRow('Categories', (vaultProvider.categories.length - 1).toString()),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFF00D4FF),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xFF00D4FF)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.security,
                    size: 20,
                    color: Color(0xFF00FF9D),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'All data is encrypted locally',
                      style: TextStyle(
                        color: Color(0xFF00FF9D),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(color: Color(0xFF00D4FF)),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Color(0xFFA0A0C0)),
          ),
          Text(
            value,
            style: TextStyle(
              color: Color(0xFFE0E0FF),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemDetailsModal extends StatefulWidget {
  final VaultItem item;
  final VaultProvider vaultProvider;
  
  const _ItemDetailsModal({
    required this.item,
    required this.vaultProvider,
  });
  
  @override
  State<_ItemDetailsModal> createState() => _ItemDetailsModalState();
}

class _ItemDetailsModalState extends State<_ItemDetailsModal> {
  bool _isPasswordVisible = false;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 60,
              height: 4,
              decoration: BoxDecoration(
                color: Color(0xFFA0A0C0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          
          Text(
            widget.item.title,
            style: TextStyle(
              color: Color(0xFFE0E0FF),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          
          if (widget.item.username != null) ...[
            _buildDetailRow('Username', widget.item.username!),
            const SizedBox(height: 10),
          ],
          
          if (widget.item.password != null) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Password:',
                    style: TextStyle(
                      color: Color(0xFFA0A0C0),
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xFF12121F),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xFF00D4FF)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _isPasswordVisible ? widget.item.password! : '••••••••',
                      style: TextStyle(
                        color: _isPasswordVisible ? Color(0xFFE0E0FF) : Color(0xFFA0A0C0),
                        fontSize: 16,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                      color: Color(0xFF00D4FF),
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            if (_isPasswordVisible) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xFFFF375F),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Color(0xFFFF375F)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.warning_amber,
                      size: 16,
                      color: Color(0xFFE0E0FF),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Make sure no one is watching your screen',
                        style: TextStyle(
                          color: Color(0xFFE0E0FF),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 10),
          ],
          
          if (widget.item.category != null) ...[
            _buildDetailRow('Category', widget.item.category!),
            const SizedBox(height: 10),
          ],
          
          if (widget.item.notes != null && widget.item.notes!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'Notes:',
              style: TextStyle(
                color: Color(0xFFA0A0C0),
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              widget.item.notes!,
              style: TextStyle(color: Color(0xFFE0E0FF)),
            ),
          ],
          
          const SizedBox(height: 20),
          Text(
            'Created: ${_formatDate(widget.item.createdAt)}',
            style: TextStyle(
              color: Color(0xFFA0A0C0),
              fontSize: 12,
            ),
          ),
          Text(
            'Updated: ${_formatDate(widget.item.updatedAt)}',
            style: TextStyle(
              color: Color(0xFFA0A0C0),
              fontSize: 12,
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
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Close'),
                ),
              ),
              
              const SizedBox(width: 10),

              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _deleteItem(context, widget.item);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF375F),
                    foregroundColor: Color(0xFFE0E0FF),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Delete'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            '$label:',
            style: TextStyle(
              color: Color(0xFFA0A0C0),
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: TextStyle(
              color: Color(0xFFE0E0FF),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
  
  void _deleteItem(BuildContext context, VaultItem item) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Color(0xFF1A1A2E),
        title: Text(
          'Delete Item',
          style: TextStyle(color: Color(0xFFE0E0FF)),
        ),
        content: Text(
          'Are you sure you want to delete "${item.title}"?',
          style: TextStyle(color: Color(0xFFA0A0C0)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Cancel',
              style: TextStyle(color: Color(0xFFA0A0C0)),
            ),
          ),
          TextButton(
            onPressed: () {
              widget.vaultProvider.deleteItem(item.id);
              Navigator.pop(dialogContext); // Close the dialog
              Navigator.pop(context); // Close the bottom sheet
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Deleted "${item.title}"'),
                  backgroundColor: Color(0xFF12121F),
                ),
              );
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Color(0xFFE0E0FF)),
            ),
          ),
        ],
      ),
    );
  }
  
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}