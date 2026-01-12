class MockUsers {
  static final List<Map<String, String>> users = [
    {'name': 'João Silva', 'email': 'joao.silva@email.com', 'phone': '(11) 98765-4321'},
    {'name': 'Maria Santos', 'email': 'maria.santos@email.com', 'phone': '(21) 99876-5432'},
    {'name': 'Pedro Oliveira', 'email': 'pedro.oliveira@email.com', 'phone': '(31) 98888-7777'},
    {'name': 'Ana Costa', 'email': 'ana.costa@email.com', 'phone': '(41) 97777-6666'},
    {'name': 'Carlos Pereira', 'email': 'carlos.pereira@email.com', 'phone': '(51) 96666-5555'},
    {'name': 'Juliana Lima', 'email': 'juliana.lima@email.com', 'phone': '(61) 95555-4444'},
    {'name': 'Rafael Souza', 'email': 'rafael.souza@email.com', 'phone': '(71) 94444-3333'},
    {'name': 'Fernanda Alves', 'email': 'fernanda.alves@email.com', 'phone': '(81) 93333-2222'},
    {'name': 'Lucas Martins', 'email': 'lucas.martins@email.com', 'phone': '(85) 92222-1111'},
    {'name': 'Beatriz Rocha', 'email': 'beatriz.rocha@email.com', 'phone': '(91) 91111-0000'},
  ];

  /// Retorna um usuário aleatório do mock
  static Map<String, String> getRandomUser() {
    users.shuffle();
    return users.first;
  }
}
