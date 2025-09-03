import 'package:flutter/material.dart';

class Categoria {
  final String nome;
  final String imagem;

  Categoria({required this.nome, required this.imagem});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Categoria> categorias = [
    Categoria(nome: 'oldtimer', imagem: ('assets/oldtimer.jpg')),
    Categoria(nome: 'car', imagem: ('assets/car.jpg')),
    Categoria(nome: 'oldtimer', imagem: ('assets/oldtimer.jpg')),
    Categoria(nome: 'oldtimer', imagem: ('assets/oldtimer.jpg')),
    Categoria(nome: 'car', imagem: ('assets/car.jpg')),
    Categoria(nome: 'car', imagem: ('assets/car.jpg')),
    Categoria(nome: 'oldtimer', imagem: ('assets/oldtimer.jpg')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
        title: Image.asset('assets/logo.png', height: 40),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.person_2_outlined)),
          IconButton(
            icon: Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: categorias.length,
        itemBuilder: (context, index) {
          final categoria = categorias[index];
          return ListTile(
            leading: Image.asset(categoria.imagem, width: 40, height: 40),
            title: Text(categoria.nome),
          );
        },
      ),
    );
  }
}
