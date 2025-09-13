# 📅 Gerenciador de Tarefas em Flutter

Aplicativo desenvolvido em **Flutter** como parte da ACQA, que permite ao usuário:

- Realizar **cadastro e login**
- Navegar por um **calendário**
- **Adicionar, listar, concluir e remover** tarefas diárias
- Organizar tarefas por **pendentes primeiro** e depois concluídas (em ordem alfabética)

---

## 🚀 Tecnologias Utilizadas
- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- [TableCalendar](https://pub.dev/packages/table_calendar) (biblioteca de calendário)
- Gerenciamento de estado simples via **Services (em memória)**

---

## 📸 Telas do Aplicativo
### 🔐 Login & Cadastro
- Cadastro de novo usuário
- Login validado com email e senha  
- Mensagens de erro e sucesso

### 📅 Calendário
- Seleção de datas
- Integração com lista de tarefas

### ✅ Lista de Tarefas
- Adição de novas tarefas
- Marcação de tarefas como concluídas
- Exclusão de tarefas
- Ordenação automática (pendentes > concluídas)


## 🛠️ Estrutura do Projeto
lib/
├─ main.dart
├─ models/
│ └─ tarefa.dart # Modelo da Tarefa
├─ services/
│ ├─ auth_service.dart # Simulação de autenticação em memória
│ └─ tarefa_service.dart # Armazenamento de tarefas por data
├─ screens/
│ ├─ login_screen.dart # Tela de Login
│ ├─ cadastro_screen.dart # Tela de Cadastro
│ ├─ calendario_screen.dart # Tela de Calendário
│ └─ tarefa_screen.dart # Tela de Tarefas