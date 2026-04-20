import 'package:flutter/material.dart';
import 'package:counterapp/presentation/screen/mision_screen.dart';
import 'package:counterapp/presentation/screen/vista1_screen.dart';
import 'package:counterapp/presentation/screen/vista2_screen.dart';
import 'package:counterapp/presentation/screen/vista3_screen.dart';
import 'package:counterapp/presentation/screen/login_screen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CounterApp'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.logout_rounded),
          )
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(child: Image.asset('assets/imagen/logo.jpeg')),

            ListTile(
              title: Text('counterApp'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            Divider(),

            ListTile(
              title: Text('counterApp'),
              subtitle: Text('encuentra nuestra mision'),
              leading: Icon(Icons.military_tech,
              color: Colors.purple),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MisionScreen()),
                );
              },
            ),

            ListTile(
              title: Text('vista 1'),
              subtitle: Text('mi playa '),
              leading: Icon(Icons.beach_access,
              color: Colors.blue),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Vista1Screen()),
                );
              },
            ),

            ListTile(
              title: Text('vista 2'),
              subtitle: Text('mi musica'),
              leading: Icon(Icons.audiotrack,
              color: Colors.green),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Vista2Screen()),
                );
              },
            ),

            ListTile(
              title: Text('vista 3'),
              subtitle: Text('mis cosas favoritas'),
              leading: Icon(Icons.favorite,
              color: Colors.red),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Vista3Screen()),
                );
              },
            ),

            ListTile(
              title: Text('Login'),
              leading: Icon(Icons.login,
              color: Colors.pink,),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              'Click${counter == 1 ? '' : 's'}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _CustomButton(
            icon: Icons.refresh_outlined,
            onpressed: () {
              setState(() {
                counter = 0;
              });
            },
            nombre: 'Reset',
          ),
          SizedBox(height: 10),
          _CustomButton(
            icon: Icons.plus_one_outlined,
            onpressed: () {
              setState(() {
                counter++;
              });
            },
            nombre: 'añadir',
          ),
          SizedBox(height: 10),
          _CustomButton(
            icon: Icons.exposure_minus_1_rounded,
            onpressed: () {
              setState(() {
                if (counter <= 0) {
                  return;
                }
                counter--;
              });
            },
            nombre: 'restar',
          ),
          SizedBox(height: 10)
        ],
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onpressed;
  final String nombre;

  const _CustomButton({
    required this.icon,
    this.onpressed,
    required this.nombre,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 20,
      hoverColor: Colors.black,
      tooltip: '$nombre',
      onPressed: onpressed,
      child: Icon(icon),
    );
  }
}