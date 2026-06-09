import 'package:flutter/material.dart';
import 'package:math_tutor/core/models/category_model.dart';
import 'package:math_tutor/core/models/topic_content.dart';
import 'package:math_tutor/features/topics/presentation/screens/topic_detail_screen.dart';

class TopicListScreen extends StatelessWidget {
  final MathCategory category;

  const TopicListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final topics = topicDatabase[category.id] ?? {};

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        backgroundColor: category.color,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: category.topics.length,
        itemBuilder: (context, index) {
          final topicName = category.topics[index];
          final topicContent = topics[topicName];

          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(
                color: category.color.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: InkWell(
              onTap: () {
                if (topicContent != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TopicDetailScreen(
                        topic: topicContent,
                        categoryColor: category.color,
                      ),
                    ),
                  );
                }
              },
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: category.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: category.color,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            topicName,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            topicContent?.difficulty ?? 'General',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: topicContent?.difficulty == 'Beginner'
                                  ? Colors.green
                                  : topicContent?.difficulty == 'Intermediate'
                                      ? Colors.orange
                                      : Colors.red,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: category.color,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
