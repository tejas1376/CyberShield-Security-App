import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

class HardwareAuditCard extends StatefulWidget {
  const HardwareAuditCard({super.key});

  @override
  State<HardwareAuditCard> createState() => _HardwareAuditCardState();
}

class _HardwareAuditCardState extends State<HardwareAuditCard> {
  String deviceModel = 'Loading...';
  String osVersion = 'Loading...';
  String deviceBrand = 'Loading...';
  String androidVersion = 'Loading...';

  @override
  void initState() {
    super.initState();
    _getDeviceInfo();
  }

  Future<void> _getDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    
    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        setState(() {
          deviceModel = androidInfo.model;
          deviceBrand = androidInfo.brand;
          osVersion = 'Android ${androidInfo.version.release}';
          androidVersion = androidInfo.version.sdkInt.toString();
        });
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        setState(() {
          deviceModel = iosInfo.utsname.machine;
          deviceBrand = 'Apple';
          osVersion = 'iOS ${iosInfo.systemVersion}';
        });
      }
    } catch (e) {
      setState(() {
        deviceModel = 'Unknown';
        osVersion = 'Unknown';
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
                    Icons.memory,
                    color: Color(0xFF00D4FF),
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Hardware Audit',
                    style: TextStyle(
                      color: Color(0xFFE0E0FF),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              _buildInfoRow('Device Model', deviceModel),
              const SizedBox(height: 8),
              _buildInfoRow('Brand', deviceBrand),
              const SizedBox(height: 8),
              _buildInfoRow('OS Version', osVersion),
              const SizedBox(height: 8),
              _buildInfoRow('SDK Version', androidVersion),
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
        Text(
          value,
          style: TextStyle(
            color: Color(0xFFE0E0FF),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}