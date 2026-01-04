import 'package:flutter/material.dart';
import 'package:cyber_shield/models/vault_item.dart';

class VaultItemCard extends StatelessWidget {
  final VaultItem item;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  
  const VaultItemCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: _getIconColor(item),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getIcon(item),
                  color: Colors.white,
                  size: 24,
                ),
              ),
              
              const SizedBox(width: 16),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        color: Color(0xFFE0E0FF),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 4),
                    
                    if (item.username != null)
                      Text(
                        item.username!,
                        style: const TextStyle(
                          color: Color(0xFFA0A0C0),
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    
                    if (item.password != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: const [
                          Icon(
                            Icons.lock_outline,
                            size: 14,
                            color: Color(0xFFA0A0C0),
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Password: ••••••••',
                            style: TextStyle(
                              color: Color(0xFFA0A0C0),
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ],
                    
                    const SizedBox(height: 8),
                    
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule,
                          size: 12,
                          color: Color(0xFFA0A0C0),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatDate(item.updatedAt),
                          style: const TextStyle(
                            color: Color(0xFFA0A0C0),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              if (item.password != null)
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(
                    Icons.visibility_outlined,
                    size: 18,
                    color: Color(0xFF00FF9D),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  
  IconData _getIcon(VaultItem item) {
    if (item.password != null) {
      return Icons.lock;
    } else if (item.notes != null) {
      return Icons.note;
    } else if (item.category?.toLowerCase().contains('email') == true) {
      return Icons.email;
    } else if (item.category?.toLowerCase().contains('finance') == true) {
      return Icons.account_balance;
    } else if (item.category?.toLowerCase().contains('network') == true) {
      return Icons.wifi;
    }
    return Icons.security;
  }
  
  Color _getIconColor(VaultItem item) {
    if (item.password != null) {
      return const Color(0xFF00D4FF);
    } else if (item.notes != null) {
      return const Color(0xFF9D4EDD);
    } else if (item.category?.toLowerCase().contains('email') == true) {
      return Colors.red;
    } else if (item.category?.toLowerCase().contains('finance') == true) {
      return Colors.green;
    } else if (item.category?.toLowerCase().contains('network') == true) {
      return Colors.orange;
    }
    return const Color(0xFF00FF9D);
  }
  
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 30) {
      return '${difference.inDays ~/ 30}m ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    }
    return 'Just now';
  }
}