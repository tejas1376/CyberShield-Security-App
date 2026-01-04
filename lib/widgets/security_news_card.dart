import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class SecurityNewsCard extends StatefulWidget {
  const SecurityNewsCard({super.key});

  @override
  State<SecurityNewsCard> createState() => _SecurityNewsCardState();
}

class _SecurityNewsCardState extends State<SecurityNewsCard> {
  List<NewsItem> newsItems = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchSecurityNews();
  }

  Future<void> _fetchSecurityNews() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://newsapi.org/v2/everything?q=cybersecurity OR security breach OR malware&sortBy=publishedAt&pageSize=5&apiKey=YOUR_API_KEY_HERE',
        ),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final articles = data['articles'] as List;

        setState(() {
          newsItems = articles.map((article) {
            return NewsItem(
              title: article['title'] ?? 'No title',
              description: article['description'] ?? 'No description available',
              url: article['url'] ?? '',
              publishedAt: article['publishedAt'] ?? '',
              source: article['source']['name'] ?? 'Unknown',
            );
          }).take(5).toList();
          isLoading = false;
        });
      } else {
        _loadStaticTips();
      }
    } catch (e) {
      _loadStaticTips();
    }
  }

  void _loadStaticTips() {
    setState(() {
      newsItems = [
        NewsItem(
          title: 'Use Strong Passwords',
          description: 'Create passwords with at least 12 characters, mixing uppercase, lowercase, numbers, and symbols.',
          url: '',
          publishedAt: '',
          source: 'Security Tip',
        ),
        NewsItem(
          title: 'Enable Two-Factor Authentication',
          description: 'Add an extra layer of security to your accounts with 2FA whenever possible.',
          url: '',
          publishedAt: '',
          source: 'Security Tip',
        ),
        NewsItem(
          title: 'Keep Software Updated',
          description: 'Regularly update your operating system and apps to patch security vulnerabilities.',
          url: '',
          publishedAt: '',
          source: 'Security Tip',
        ),
        NewsItem(
          title: 'Be Cautious with Links',
          description: 'Never click on suspicious links in emails or messages. Verify the sender first.',
          url: '',
          publishedAt: '',
          source: 'Security Tip',
        ),
        NewsItem(
          title: 'Use a VPN on Public WiFi',
          description: 'Protect your data on public networks by using a Virtual Private Network.',
          url: '',
          publishedAt: '',
          source: 'Security Tip',
        ),
      ];
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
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
                  Icons.newspaper,
                  color: Color(0xFF00D4FF),
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Security News',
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
                        Color(0xFF9D4EDD),
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 16),

            if (isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    'Loading news...',
                    style: TextStyle(
                      color: Color(0xFFA0A0C0),
                    ),
                  ),
                ),
              )
            else if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: TextStyle(color: Color(0xFFFF375F)),
              )
            else
              SizedBox(
                height: 300,
                child: ListView.separated(
                  itemCount: newsItems.length,
                  separatorBuilder: (context, index) => Divider(
                    color: Color(0xFFA0A0C0),
                    height: 16,
                  ),
                  itemBuilder: (context, index) {
                    return _buildNewsItem(newsItems[index]);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewsItem(NewsItem item) {
    return InkWell(
      onTap: () {
        if (item.url.isNotEmpty) {
          _launchURL(item.url);
        }
      },
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFF9D4EDD),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                item.source == 'Security Tip' ? Icons.lightbulb : Icons.article,
                color: Color(0xFF9D4EDD),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Color(0xFFE0E0FF),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Color(0xFFA0A0C0),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.source,
                    style: TextStyle(
                      color: Color(0xFF9D4EDD),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            
            if (item.url.isNotEmpty)
              Icon(
                Icons.arrow_forward_ios,
                color: Color(0xFFA0A0C0),
                size: 14,
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class NewsItem {
  final String title;
  final String description;
  final String url;
  final String publishedAt;
  final String source;

  NewsItem({
    required this.title,
    required this.description,
    required this.url,
    required this.publishedAt,
    required this.source,
  });
}