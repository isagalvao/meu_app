import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meu_app/services/auth_service.dart';

class Menu extends StatelessWidget {
  final User user;
  const Menu({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView( children: [
        UserAccountsDrawerHeader(
         accountName:  Text(user.displayName != null ? user.displayName! : ''),
         accountEmail: Text(user.email!),
         currentAccountPicture: const CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.manage_accounts_rounded, size: 40),
         ),
        ),
        ListTile(
          leading: const Icon(Icons.exit_to_app),
          title: const Text('Sair'),
          onTap: () async {
             await AuthService().deslogar();
             Navigator.of(context).pop();
          },
        )
      ]),
    );
  }
}
