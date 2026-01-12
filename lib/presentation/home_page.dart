import 'package:drift_poc/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drift + Provider POC'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // Botão para adicionar usuário aleatório
          IconButton(
            icon: const Icon(Icons.person_add),
            tooltip: 'Adicionar usuário aleatório',
            onPressed: () {
              context.read<UserProvider>().addRandomUser();
            },
          ),
          // Botão para limpar todos
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Limpar todos',
            onPressed: () {
              _showClearConfirmation(context);
            },
          ),
        ],
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          // Loading
          if (userProvider.isLoading && userProvider.users.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          // Lista vazia
          if (userProvider.users.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_off_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text('Nenhum usuário cadastrado', style: TextStyle(fontSize: 18, color: Colors.grey[600])),
                  const SizedBox(height: 8),
                  Text('Clique no botão + para adicionar', style: TextStyle(fontSize: 14, color: Colors.grey[500])),
                ],
              ),
            );
          }

          // Lista com usuários
          return Column(
            children: [
              // Header com contagem
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: Colors.blue[50],
                child: Row(
                  children: [
                    Icon(Icons.people, color: Colors.blue[700]),
                    const SizedBox(width: 8),
                    Text(
                      '${userProvider.userCount} usuário(s) cadastrado(s)',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue[700]),
                    ),
                  ],
                ),
              ),
              // Lista de usuários
              Expanded(
                child: ListView.builder(
                  itemCount: userProvider.users.length,
                  itemBuilder: (context, index) {
                    final user = userProvider.users[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.primaries[user.id % Colors.primaries.length],
                          child: Text(
                            user.name[0].toUpperCase(),
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                        title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Row(
                              children: [const Icon(Icons.email, size: 14), const SizedBox(width: 4), Text(user.email)],
                            ),
                            Row(
                              children: [const Icon(Icons.phone, size: 14), const SizedBox(width: 4), Text(user.phone)],
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            context.read<UserProvider>().removeUser(user.id);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      // FAB alternativo
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.read<UserProvider>().addRandomUser();
        },
        icon: const Icon(Icons.person_add),
        label: const Text('Adicionar'),
      ),
    );
  }

  void _showClearConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar'),
        content: const Text('Deseja realmente limpar todos os usuários?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              context.read<UserProvider>().clearAllUsers();
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Limpar'),
          ),
        ],
      ),
    );
  }
}
