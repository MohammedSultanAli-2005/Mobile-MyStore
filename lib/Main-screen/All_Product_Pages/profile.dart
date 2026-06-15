import 'package:final_project/Providers/sherd.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    return Scaffold(
      body: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'The Name is ',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              user.name ?? '',
              style: Theme.of(
                context,
              ).textTheme.headlineLarge!.copyWith(color: Color(0xFFB71C1C)),
            ),
            Text(
              'Email is ',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              user.email ?? '',
              style: Theme.of(
                context,
              ).textTheme.headlineLarge!.copyWith(color: Color(0xFFB71C1C)),
            ),
            Text(
              'Pass word ',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              user.password ?? '',
              style: Theme.of(
                context,
              ).textTheme.headlineLarge!.copyWith(color: Color(0xFFB71C1C)),
            ),
          ],
        ),
      ),
    );
  }
}
