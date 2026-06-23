import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 237, 35, 160),
        ),

        tooltipTheme: const TooltipThemeData(
          decoration: BoxDecoration(color: Color.fromARGB(255, 237, 118, 164)),
        ),
      ),
      home: const MyHomePage(title: 'Meu Perfil'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  //esqueleto principal (menu e barras) esqueleto que toda pagina vai ter
  int _paginaAtual = 0;

  final List<Widget> paginas = const [
    SobrePage(),
    FormacaoPage(),
    ContatoPage(),
  ];

  void selecionarPagina(int indice) {
    setState(() {
      _paginaAtual = indice;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(210, 252, 121, 171),

        iconTheme: const IconThemeData(color: Color.fromARGB(255, 141, 2, 81)),

        title: const Text(
          "Minha Apresentação",
          style: TextStyle(
            color: Color.fromARGB(255, 160, 4, 93),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(210, 252, 121, 171),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/images/perfil.jpeg'),
                  ),

                  SizedBox(height: 10),
                  Text(
                    'Maiara Teixeira',
                    style: TextStyle(
                      color: Color.fromARGB(255, 160, 4, 93),
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),

            Tooltip(
              message: 'Sobre mim',
              child: ListTile(
                leading: const Icon(
                  Icons.person,
                  color: Color.fromARGB(255, 171, 6, 86),
                ),
                title: const Text(
                  'Sobre Mim',
                  style: TextStyle(color: Color.fromARGB(255, 171, 6, 86)),
                ),
                onTap: () {
                  selecionarPagina(0);
                  Navigator.pop(context);
                },
              ),
            ),

            Tooltip(
              message: 'Formação',
              child: ListTile(
                leading: const Icon(
                  Icons.school,
                  color: Color.fromARGB(255, 171, 6, 86),
                ),
                title: const Text(
                  'Formação',
                  style: TextStyle(color: Color.fromARGB(255, 171, 6, 86)),
                ),
                onTap: () {
                  selecionarPagina(1);
                  Navigator.pop(context);
                },
              ),
            ),

            Tooltip(
              message: 'Contato',
              child: ListTile(
                leading: const Icon(
                  Icons.email,
                  color: Color.fromARGB(255, 171, 6, 86),
                ),
                title: const Text(
                  'Contato',
                  style: TextStyle(color: Color.fromARGB(255, 171, 6, 86)),
                ),
                onTap: () {
                  selecionarPagina(2);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
      body: paginas[_paginaAtual],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _paginaAtual,
        onTap: selecionarPagina,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.info,color: Color.fromARGB(255, 171, 6, 86), ), label: 'Sobre'),
          BottomNavigationBarItem(icon: Icon(Icons.school, color: Color.fromARGB(255, 171, 6, 86),), label: 'Formação'),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail, color: Color.fromARGB(255, 171, 6, 86),),
            label: 'Contato',
          ),
        ],
      ),
    );
  }
}

class SobrePage extends StatelessWidget {
  //fazer nova pagina
  const SobrePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(
          child: Text(
            'Quem eu sou',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 171, 6, 86),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: CircleAvatar(
            radius: 100,
            backgroundColor: Color.fromARGB(255, 219, 9, 90),
            child: CircleAvatar(
              radius: 95,
              backgroundImage: AssetImage('assets/images/perfil.jpeg'),
            ),
          ),
        ),

        const SizedBox(height: 30), // espaço abaixo da foto

        Card(
          //usei no lugar do  _buildInforow para deixar como cartões tbm
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Nome: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text: 'Maiara',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.cake, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Idade: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text: '22 Anos',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.work, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Profissâo: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text: 'Estudante',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.location_city, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Instituição: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text: 'UESPI',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.brush, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Área de Interessse: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text:
                        'Dsenvolvimento de aplicativos móveis com foco em design intuitivo, experiência do usuário e interfaces modernas',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.track_changes, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Objetivo: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text:
                        'Alcançar o nível de desenvolvedora sênior, contribuindo para a criação de sistemas inovadores e interfaces altamente personalizadas, capazes de oferecer experiências digitais modernas e eficientes.',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.desktop_windows, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Tecnologias Favoritas: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text: 'Dart, Flutter e Java',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.favorite, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Hobbies: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text: 'Leitura, Animações e Tecnologias.',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 171, 6, 86),
              child: Icon(Icons.emoji_events, color: Colors.white),
            ),
            title: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Conquistas: ',
                    style: TextStyle(
                      color: Color.fromARGB(255, 171, 6, 86),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(
                    text:
                        'Desenvolvimento de aplicações mobile e projetos acadêmicos voltados à inovação tecnológica.',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ],
              ),
            ),
          ),
        ),

        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // aspas de cima
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(
                      Icons.format_quote,
                      color: Color.fromARGB(255, 171, 6, 86),
                    ),
                    Icon(Icons.favorite, color: Color.fromARGB(255, 175, 6, 86), size: 20),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  'A tecnologia é a ferramenta para transformar ideias em realidade.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    fontSize: 16,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 10),

                // aspas de baixo
                const Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.format_quote,
                    color: Color.fromARGB(255, 171, 6, 86),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class FormacaoPage extends StatelessWidget {
  //fazer nova pagina
  const FormacaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        Text(
          'Formação Acadêmica',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 171, 6, 86),
          ),
        ),

        SizedBox(height: 30),

        //card = cartão visual
        Card(
          child: ListTile(
            leading: Icon(Icons.computer, color: const Color.fromARGB(255, 171, 6, 86),),
            title: Text('Ciência da computação'),
            subtitle: Text('Graduação'),
          ),
        ),

        Card(
          child: ListTile(
            leading: Icon(Icons.school, color: const Color.fromARGB(255, 171, 6, 86),),
            title: Text('Especializações'),
            subtitle: Text('Marketing, Web e Desenvolvimento Mobile'),
          ),
        ),

        Card(
          child: ListTile(
            leading: Icon(Icons.phone_android, color: const Color.fromARGB(255, 171, 6, 86),),
            title: Text('Mestrado em Desenvolvimento Mobile'),
            subtitle: Text('Aplicações Android e iOS'),
          ),
        ),

        Card(
          child: ListTile(
            leading: Icon(Icons.military_tech, color: const Color.fromARGB(255, 171, 6, 86),),
            title: Text('Doutorado em Computação Ubíqua'),
            subtitle: Text('Aplicações Inteligentes para Dispositivos Móveis'),
          ),
        ),

        Card(
          child: ListTile(
            leading: Icon(Icons.workspace_premium, color: const Color.fromARGB(255, 171, 6, 86),),
            title: Text('Projetos Acadêmicos'),
            subtitle: Text('Aplicativo Mobile para Controle Financeiro'),
          ),
        ),

        Card(
          child: ListTile(
            leading: Icon(Icons.language, color: const Color.fromARGB(255, 171, 6, 86),),
            title: Text('Idiomas'),
            subtitle: Text('Português (Nativo), Inglês (Avançado)'),
          ),
        ),
      ],
    );
  }
}

class ContatoPage extends StatelessWidget {
  //fazer nova pagina
  const ContatoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Contato',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 158, 6, 80),
          ),
        ),

        const SizedBox(height: 30),

        Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('assets/images/perfil.jpeg'),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Maiara Teixeira',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const Text(
                  'Desenvolvedora Mobile',
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 20),

                Icon(
                  Icons.favorite,
                  color: const Color.fromARGB(255, 171, 6, 86),
                  size: 30,
                ),

                const Divider(),

                ListTile(
                  leading: const Icon(
                    Icons.email,
                    color: Color.fromARGB(255, 171, 6, 86),
                  ),
                  title: const Text('E-mail'),
                  subtitle: const Text('maiara@email.com'),
                ),

                ListTile(
                  leading: const Icon(
                    Icons.business_center,
                    color: Color.fromARGB(255, 171, 6, 86),
                  ),
                  title: const Text('Linkedin'),
                  subtitle: const Text('linkedin.com/in/maiara-teixeira'),
                ),

                ListTile(
                  leading: const Icon(
                    Icons.account_tree,
                    color: Color.fromARGB(255, 171, 6, 86),
                  ),
                  title: const Text('GitHub'),
                  subtitle: const Text('github.com/maiara'),
                ),

                ListTile(
                  leading: const Icon(
                    Icons.phone,
                    color: Color.fromARGB(255, 171, 6, 86),
                  ),
                  title: const Text('Telefone'),
                  subtitle: const Text('(89) 99999-9999'),
                ),

                ListTile(
                  leading: const Icon(
                    Icons.location_on,
                    color: Color.fromARGB(255, 171, 6, 86),
                  ),
                  title: const Text('Cidade'),
                  subtitle: const Text('Floriano - PI'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildInforow(IconData icon, String text) {
  //monta a linha de informação (ícone + texto)
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, size: 20, color: Color.fromARGB(255, 171, 6, 86)),
      const SizedBox(width: 10),
      Flexible(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            color: Color.fromARGB(255, 173, 13, 85),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  );
}
