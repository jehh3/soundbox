import 'package:flutter/material.dart';

class Playlist extends StatefulWidget {
  const Playlist({super.key});

  @override
  State<Playlist> createState() => _PlaylistState();
}

class _PlaylistState extends State<Playlist> {
  int _pagina = 0;
  final _pesquisa = TextEditingController();
  String? _erro;
  String? _termo;

  void _pesquisar() {
    final termo = _pesquisa.text.trim();
    setState(() {
      _erro = termo.isEmpty ? 'Digite o nome de uma música.' : null;
      _termo = termo.isEmpty ? null : termo;
    });
  }

  @override
  void dispose() {
    _pesquisa.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SoundBox'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _pagina,
        selectedItemColor: Colors.deepPurple,
        onTap: (index) => setState(() => _pagina = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Pesquisa'),
          BottomNavigationBarItem(icon: Icon(Icons.library_music), label: 'Biblioteca'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_pagina == 0) ...[
                const Text(
                  'Qual é o som de hoje?',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Suas músicas e artistas favoritos em um só lugar.',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.deepPurple.shade200),
                  ),
                  child: const Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.deepPurple,
                        child: Icon(Icons.headphones,
                            size: 30, color: Colors.white),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Sua trilha sonora',
                                style: TextStyle(fontSize: 20,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Text('Uma playlist para cada momento do seu dia.'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const SizedBox(height: 24),
                const SizedBox(height: 24),
                const Text('Artistas favoritos',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('Matuê')),
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('Alee')),
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('TZ da Coronel')),
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('Teto')),
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('WIU')),
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('Brandão')),
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('Veigh')),
                    Chip(avatar: Icon(Icons.person, size: 18),
                        label: Text('Yunk Vino')),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Ouvidas recentemente',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.deepPurple.shade100),
                  ),
                  child: const Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.music_note, color: Colors.deepPurple),
                        title: Text('M4'),
                        subtitle: Text('Teto'),
                      ),
                      Divider(height: 1, indent: 16, endIndent: 16),
                      ListTile(
                        leading: Icon(Icons.music_note, color: Colors.deepPurple),
                        title: Text('Anos Luz'),
                        subtitle: Text('Matuê'),
                      ),
                      Divider(height: 1, indent: 16, endIndent: 16),
                      ListTile(
                        leading: Icon(Icons.music_note, color: Colors.deepPurple),
                        title: Text('Coração de Gelo'),
                        subtitle: Text('WIU'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Center(
                  child: Text('Dê o play no seu dia.',
                      style: TextStyle(color: Colors.black54)),
                ),
                const SizedBox(height: 8),
                ],
                if (_pagina == 1) ...[
                  const Text('Pesquisa', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                TextField(
                  controller: _pesquisa,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _pesquisar(),
                  onChanged: (_) {
                    if (_erro != null) {
                      setState(() => _erro = null);
                    }
                  },
                  decoration: InputDecoration(
                    labelText: 'Pesquisar música',
                    hintText: 'Digite o nome da música',
                    prefixIcon: const Icon(Icons.search),
                    border: const OutlineInputBorder(),
                    errorText: _erro,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _pesquisar,
                    child: const Text('Pesquisar'),
                  ),
                ),
                if (_termo != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text('Você pesquisou por: $_termo'),
                  ),
                ],
                if (_pagina == 2) ...[
                  const Text('Biblioteca', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                const Text('Minhas playlists',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFEDE7F6),
                          child: Icon(Icons.favorite, color: Colors.deepPurple),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('No repeat',
                                  style: TextStyle(fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(height: 6),
                              Text('Aquelas que nunca enjoam.'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFE3F2FD),
                          child: Icon(Icons.menu_book, color: Colors.blue),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Foco nos estudos',
                                  style: TextStyle(fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(height: 6),
                              Text('Uma companhia para se concentrar.'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Color(0xFFFFF3E0),
                          child: Icon(Icons.wb_sunny, color: Colors.orange),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Fim de tarde',
                                  style: TextStyle(fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(height: 6),
                              Text('Para relaxar depois de um dia cheio.'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ],
                if (_pagina == 3) ...[
                  const Text('Perfil', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  const Center(child: CircleAvatar(radius: 42, backgroundColor: Colors.deepPurple, child: Icon(Icons.person, size: 44, color: Colors.white))),
                  const SizedBox(height: 16),
                  const Center(child: Text('Usuário SoundBox', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                  const SizedBox(height: 24),
                  const ListTile(leading: Icon(Icons.library_music), title: Text('Playlists'), trailing: Text('3')),
                  const ListTile(leading: Icon(Icons.favorite), title: Text('Artistas favoritos'), trailing: Text('8')),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
