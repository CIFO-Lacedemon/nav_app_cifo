import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nav_app_cifo/routes/app_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pagina Principal")),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigator.pushNamed(context, '/second');
            context.goNamed(AppRouter.second.name);
          },
          child: Text("Ir a la segunda pagina"),
        ),
      ),
    );
  }
}
