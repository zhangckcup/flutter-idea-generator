import 'package:english_words/english_words.dart';
import 'package:flutter/foundation.dart';
import 'llm_service.dart';

class MyAppState extends ChangeNotifier {
  var current = WordPair.random();
  bool _isLoading = false;
  String _error = '';

  // 是否正在加载新的创意
  bool get isLoading => _isLoading;
  
  // 错误信息
  String get error => _error;

  // 获取新的创意（原来的方法）
  void getNext() {
    current = WordPair.random();
    notifyListeners();
  }

  // 从LLM获取新的创意
  Future<void> getCreativeIdeaFromLLM() async {
    // 设置加载状态
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      // 调用LLM服务获取新创意
      final idea = await LlmService.generateCreativeIdea();
      
      // 将获取到的创意转换为WordPair格式
      // 注意：这里我们简单地将创意分割成两个单词，实际应用中可以根据需要调整
      final words = idea.split(' ');
      if (words.length >= 2) {
        current = WordPair(words[0], words[1]);
      } else {
        // 如果只有一个词，则重复使用
        current = WordPair(idea, idea);
      }
    } catch (e) {
      _error = '获取创意失败，请重试';
      // 出错时仍然生成一个随机创意
      current = WordPair.random();
    } finally {
      // 重置加载状态
      _isLoading = false;
      notifyListeners();
    }
  }
}