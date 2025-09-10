import 'package:easy_mart/providers/user_provider.dart';
import 'package:easy_mart/screens/user_details_screen.dart';
import 'package:easy_mart/widgets/error_widget.dart';
import 'package:easy_mart/widgets/user_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen2 extends StatefulWidget {
  const HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreen2State();
}

class _HomeScreen2State extends State<HomeScreen2> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // Future.microtask(() {
    //   Provider.of<UserProvider>(context, listen: false).fetchUsers();
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UserProvider>(context, listen: false).fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Users"), centerTitle: true),
      body: RefreshIndicator(
        onRefresh: () => userProvider.fetchUsers(),
        child: Builder(
          builder: (context) {
            if (userProvider.isLoafing) {
              return Center(child: CircularProgressIndicator());
            }
            if (userProvider.error != null) {
              return CustomErrorWidget(
                message: userProvider.error!,
                onRetry: () => userProvider.fetchUsers(),
              );
            }
            return ListView.separated(
              itemCount: userProvider.users.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final user = userProvider.users[index];
                return UserTile(
                  user: user,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => UserDetailsScreen(user: user),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
