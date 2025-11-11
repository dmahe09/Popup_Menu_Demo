import 'package:flutter/material.dart';

void main() {
  runApp(const PopupMenuDemoApp());
}

class PopupMenuDemoApp extends StatelessWidget {
  const PopupMenuDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PopupMenuButton Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SocialMediaPost(),
    );
  }
}

class SocialMediaPost extends StatefulWidget {
  const SocialMediaPost({super.key});

  @override
  State<SocialMediaPost> createState() => _SocialMediaPostState();
}

class _SocialMediaPostState extends State<SocialMediaPost> {
  String _selectedAction = '';
  bool _isLiked = false;
  bool _isSaved = false;

  // Handle menu item selection
  void _handleMenuSelection(String value) {
    setState(() {
      _selectedAction = value;
    });

    // Show a snackbar with the selected action
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Action: $value selected!'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('PopupMenuButton Demo'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Post Header with PopupMenuButton
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // User Avatar
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.blue,
                      child: const Text(
                        'JD',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // User Info
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'John Doe',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '2 hours ago',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // PopupMenuButton - THE STAR OF THE DEMO!
                    PopupMenuButton<String>(
                      // Property 1: icon - The visual trigger button
                      icon: const Icon(Icons.more_vert),
                      
                      // Property 2: itemBuilder - Defines the menu items
                      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                        const PopupMenuItem<String>(
                          value: 'Share',
                          child: Row(
                            children: [
                              Icon(Icons.share, size: 20),
                              SizedBox(width: 12),
                              Text('Share Post'),
                            ],
                          ),
                        ),
                        const PopupMenuItem<String>(
                          value: 'Report',
                          child: Row(
                            children: [
                              Icon(Icons.flag, size: 20),
                              SizedBox(width: 12),
                              Text('Report Post'),
                            ],
                          ),
                        ),
                        const PopupMenuItem<String>(
                          value: 'Delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete, size: 20, color: Colors.red),
                              SizedBox(width: 12),
                              Text('Delete Post', style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                      ],
                      
                      // Property 3: onSelected - Handles user's choice
                      onSelected: _handleMenuSelection,
                    ),
                  ],
                ),
              ),
              
              // Post Content
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Just finished an amazing Flutter widget presentation! 🚀 '
                  'The PopupMenuButton makes it so easy to add contextual menus to your apps.',
                  style: TextStyle(fontSize: 14),
                ),
              ),
              const SizedBox(height: 12),
              
              // Post Image
              Container(
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue[400]!, Colors.purple[500]!],
                  ),
                ),
                child: const Center(
                  child: Text(
                    'Demo Image',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              
              // Post Actions (Like, Comment, Save)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        _isLiked ? Icons.favorite : Icons.favorite_border,
                        color: _isLiked ? Colors.red : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _isLiked = !_isLiked;
                        });
                      },
                    ),
                    Text(_isLiked ? '125' : '124'),
                    const SizedBox(width: 16),
                    const Icon(Icons.comment_outlined, color: Colors.grey),
                    const SizedBox(width: 4),
                    const Text('32'),
                    const Spacer(),
                    IconButton(
                      icon: Icon(
                        _isSaved ? Icons.bookmark : Icons.bookmark_border,
                        color: _isSaved ? Colors.blue : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          _isSaved = !_isSaved;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
