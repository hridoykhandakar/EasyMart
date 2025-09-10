import 'package:easy_mart/models/user_model.dart';
import 'package:flutter/material.dart';

class UserTile extends StatelessWidget {
  final User user;
  final VoidCallback onTap;
  const UserTile({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: NetworkImage((user.avatar))),
      title: Text(user.name),
      subtitle: Text(user.email),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
