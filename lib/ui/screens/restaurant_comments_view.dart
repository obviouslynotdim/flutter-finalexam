import 'package:flutter/material.dart';
import '../../../models/restaurant.dart';
import '../screens/restaurant_comments_form.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentsView({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  List<String> comments = [
    'W restaurant',
    'Nice food',
    'AaZonnnnnn',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.restaurant.name)),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final newComment = await Navigator.push<String>(
            context,
            MaterialPageRoute(
              builder: (_) => const CommentFormView(),
            ),
          );

          if (newComment != null) {
            setState(() {
              comments.add(newComment);
            });
          }
        },
      ),
      body: ListView.builder(
        itemCount: comments.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(comments[index]),
          );
        },
      ),
    );
  }
}
