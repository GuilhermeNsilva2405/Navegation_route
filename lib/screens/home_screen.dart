import 'package:flutter/material.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _searchText = '';

  final List<Map<String, String>> _allServiceOrders = [
    {
      'id': 'OS-2026-001',
      'client': 'Lab de Informática 3',
      'status': 'Em Andamento',
      'desc': 'Manutenção preventiva dos computadores.',
    },
    {
      'id': 'OS-2026-002',
      'client': 'Secretaria Executiva',
      'status': 'Aberta',
      'desc': 'Configuração de nova sub-rede local.',
    },
    {
      'id': 'OS-2026-003',
      'client': 'Bloco Técnico B',
      'status': 'Concluída',
      'desc': 'Troca de switch e testes de patch panel.',
    },
  ];

  List<Map<String, String>> get _filteredOrders {
    if (_searchText.isEmpty) return _allServiceOrders;
    final query = _searchText.toLowerCase();
    return _allServiceOrders.where((os) {
      return os['id']!.toLowerCase().contains(query) ||
          os['client']!.toLowerCase().contains(query) ||
          os['status']!.toLowerCase().contains(query) ||
          os['desc']!.toLowerCase().contains(query);
    }).toList();
  }

  Color _statusColor(String? status) {
    switch (status) {
      case 'Concluída':
        return Colors.green;
      case 'Em Andamento':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _statusIcon(String? status) {
    switch (status) {
      case 'Concluída':
        return Icons.check_circle;
      case 'Em Andamento':
        return Icons.pending;
      default:
        return Icons.error_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1E3A8A);
    final filtered = _filteredOrders;

    return Scaffold(
      backgroundColor: const Color(0xFFEFF6FF),
      appBar: AppBar(
        title: const Text('TechService Home'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sair do App',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título
            const Text(
              'Painel de Atividades',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 4),
            const Text('Olá, Técnico. Veja os seus chamados para hoje:'),
            const SizedBox(height: 16),

            // Campo de busca (NOVO)
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Buscar por OS, cliente ou status...',
                prefixIcon: const Icon(Icons.search, color: primaryColor),
                suffixIcon: _searchText.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchText = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFFBFDBFE)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: primaryColor, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Lista de OS
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 48, color: Colors.grey),
                          SizedBox(height: 8),
                          Text(
                            'Nenhuma OS encontrada.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final os = filtered[index];
                        final color = _statusColor(os['status']);

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          elevation: 2,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          // Borda colorida por status (NOVO)
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(
                                left: BorderSide(color: color, width: 5),
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              leading: Icon(
                                _statusIcon(os['status']),
                                color: color,
                                size: 30,
                              ),
                              title: Text(
                                '${os['id']} — ${os['client']}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(os['desc'] ?? ''),
                              ),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: color.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: color.withOpacity(0.4),
                                  ),
                                ),
                                child: Text(
                                  os['status'] ?? '',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: color,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  'Funcionalidade de criar nova OS em desenvolvimento.'),
            ),
          );
        },
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}