import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';

class IdeaDetailPage extends StatelessWidget {
  final int index;

  const IdeaDetailPage({Key? key, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 生成一个随机词组用于展示
    final idea = WordPair.random().asLowerCase;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('创意想法详情'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '创意想法 #${index + 1}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '创意内容',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 10),
                    Text(
                      idea,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              '详细描述',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 10),
            Text(
              '这是一个关于 "$idea" 的创意想法。在这里你可以添加更多关于这个创意的详细描述，'
              '包括它的用途、优势以及可能的应用场景等等。你可以发挥想象力，尽可能详细地描述这个创意。',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 20),
            Text(
              '相关标签',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 8.0,
              children: [
                Chip(label: Text('创新')),
                Chip(label: Text('实用')),
                Chip(label: Text('有趣')),
                Chip(label: Text(idea.split(' ').first)),
                Chip(label: Text(idea.split(' ').last)),
              ],
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // 在这里可以添加收藏或其他操作
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('已收藏该创意!')),
                  );
                },
                icon: Icon(Icons.favorite),
                label: Text('收藏创意'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}