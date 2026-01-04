import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class NetworkIntelCard extends StatefulWidget {
  const NetworkIntelCard({super.key});

  @override
  State<NetworkIntelCard> createState() => _NetworkIntelCardState();
}

class _NetworkIntelCardState extends State<NetworkIntelCard> {
  String publicIp = 'Loading...';
  String country = 'Loading...';
  String city = 'Loading...';
  String isp = 'Loading...';
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _getNetworkInfo();
  }

  Future<void> _getNetworkInfo() async {
    try {
      final response = await http.get(Uri.parse('https://ipapi.co/json/'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          publicIp = data['ip'] ?? 'Unknown';
          country = data['country_name'] ?? 'Unknown';
          city = data['city'] ?? 'Unknown';
          isp = data['org'] ?? 'Unknown';
          isLoading = false;
        });
      } else {
        await _getPublicIpOnly();
      }
    } catch (e) {
      await _getPublicIpOnly();
    }
  }

  Future<void> _getPublicIpOnly() async {
    try {
      final response = await http.get(Uri.parse('https://api.ipify.org?format=json'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          publicIp = data['ip'] ?? 'Unknown';
          country = 'N/A';
          city = 'N/A';
          isp = 'N/A';
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Failed to fetch IP';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Network error';
        publicIp = 'Unavailable';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: Color(0xFF1A1A2E),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.public,
                    color: Color(0xFF00D4FF),
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Network Intel',
                    style: TextStyle(
                      color: Color(0xFFE0E0FF),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  if (isLoading)
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFFE0E0FF),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              
              if (errorMessage.isEmpty) ...[
                _buildInfoRow('Public IP', publicIp),
                const SizedBox(height: 8),
                _buildInfoRow('Location', '$city, $country'),
                const SizedBox(height: 8),
                _buildInfoRow('ISP', isp),
              ] else
                Text(
                  errorMessage,
                  style: TextStyle(
                    color: Color(0xFFFF375F),
                    fontSize: 14,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Color(0xFFE0E0FF),
            fontSize: 14,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Color(0xFFE0E0FF),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}