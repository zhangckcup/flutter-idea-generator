import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'my_app_state.dart';
import 'idea_detail_page.dart';

class HomeTabPage extends StatelessWidget {
  const HomeTabPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 顶部金刚位区域
        Container(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '创意生成器',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 20),
              Text('A Long Long idea:'),
              Consumer<MyAppState>(
                builder: (context, appState, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appState.current.asLowerCase,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      if (appState.isLoading) ...[
                        SizedBox(height: 10),
                        LinearProgressIndicator(),
                        Text('正在获取新创意...')
                      ] else if (appState.error.isNotEmpty) ...[
                        SizedBox(height: 10),
                        Text(
                          appState.error,
                          style: TextStyle(color: Colors.red),
                        )
                      ]
                    ],
                  );
                },
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      var appState = context.read<MyAppState>();
                      appState.getNext();
                    },
                    child: Text('Next'),
                  ),
                  SizedBox(width: 10),
                  Consumer<MyAppState>(
                    builder: (context, appState, child) {
                      return ElevatedButton(
                        onPressed: appState.isLoading ? null : () {
                          var appState = context.read<MyAppState>();
                          appState.getCreativeIdeaFromLLM();
                        },
                        child: Text('LLM创意'),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        // 底部列表标题
        Padding(
          padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
          child: Text(
            '创意列表',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        // 列表区域
        Expanded(
          child: ListView.builder(
            itemCount: 20,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                margin: EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 4.0),
                child: ListTile(
                  leading: Icon(Icons.lightbulb_outline),
                  title: Text('创意想法 ${index + 1}'),
                  subtitle: Text(WordPair.random().asLowerCase),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => IdeaDetailPage(index: index),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}