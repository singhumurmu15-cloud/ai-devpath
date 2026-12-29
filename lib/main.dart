import 'package:flutter/material.dart';

void main() {
  runApp(const AiDevPathApp());
}

class AiDevPathApp extends StatelessWidget {
  const AiDevPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI DevPath',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class RoadmapTopic {
  final String id;
  final String phase;
  final String title;
  final String desc;
  bool done;

  RoadmapTopic({
    required this.id,
    required this.phase,
    required this.title,
    required this.desc,
    this.done = false,
  });
}

class ChatMessage {
  final bool isUser;
  final String text;
  const ChatMessage({required this.isUser, required this.text});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<RoadmapTopic> _topics = [
    RoadmapTopic(
      id: 't1',
      phase: 'Phase 1 · Foundations',
      title: 'Python Basics & OOP',
      desc: 'Variables, loops, functions, lists, dicts, and file handling.',
      done: true,
    ),
    RoadmapTopic(
      id: 't2',
      phase: 'Phase 1 · Foundations',
      title: 'Git, GitHub & NumPy/Pandas',
      desc: 'Version control, data cleaning, and CSV manipulation.',
    ),
    RoadmapTopic(
      id: 't3',
      phase: 'Phase 2 · ML & DL',
      title: 'Scikit-learn & PyTorch',
      desc: 'Regression, classification, neural networks, and autograd.',
    ),
    RoadmapTopic(
      id: 't4',
      phase: 'Phase 3 · GenAI & LLMs',
      title: 'Prompt Engineering & Gemini API',
      desc: 'Structured outputs, streaming responses, and tool calling.',
    ),
    RoadmapTopic(
      id: 't5',
      phase: 'Phase 3 · GenAI & LLMs',
      title: 'RAG & Vector Databases',
      desc: 'Chunking, embeddings, and semantic search with FAISS/Chroma.',
    ),
    RoadmapTopic(
      id: 't6',
      phase: 'Phase 4 · Deploy',
      title: 'FastAPI & Docker Deploy',
      desc: 'Build REST APIs, containerize models, and deploy to the cloud.',
    ),
  ];

  final List<ChatMessage> _messages = [
    const ChatMessage(
      isUser: false,
      text: 'Hello! I am your AI Tutor. Ask me anything about Python, ML, RAG, LLMs, FastAPI, or Docker.',
    ),
  ];

  final TextEditingController _chatController = TextEditingController();

  String _getBotReply(String input) {
    final q = input.toLowerCase();
    if (q.contains('python')) {
      return 'Python is the core language for AI development. Start with loops, functions, lists, dictionaries, OOP, and then NumPy/Pandas.';
    } else if (q.contains('rag') || q.contains('pdf') || q.contains('vector')) {
      return 'RAG retrieves relevant chunks from your documents using embeddings and a vector database, giving the LLM grounded context and reducing hallucinations.';
    } else if (q.contains('fastapi') || q.contains('docker')) {
      return 'FastAPI lets you serve AI models as fast REST APIs with Pydantic validation, and Docker packages your app so it runs reliably anywhere in the cloud.';
    } else if (q.contains('llm') || q.contains('ml')) {
      return 'Traditional ML (like Scikit-learn) shines on tabular data, while LLMs excel at language, code, reasoning, and conversational apps.';
    } else if (q.contains('overfit')) {
      return 'Overfitting happens when a model memorizes training data and performs poorly on unseen test data. Fix it with more data, regularization, dropout, or simpler models.';
    } else if (q.contains('roadmap') || q.contains('time')) {
      return 'With 1-2 focused hours a day, you can build a solid AI Software Developer foundation in about 20 weeks (4-5 months).';
    }
    return 'I can help explain Python, RAG, ML, LLMs, overfitting, FastAPI, Docker, and your study roadmap. Try asking about one of those topics!';
  }

  void _sendMessage() {
    final text = _chatController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(isUser: true, text: text));
      _messages.add(ChatMessage(isUser: false, text: _getBotReply(text)));
      _chatController.clear();
    });
  }

  double get _progress {
    if (_topics.isEmpty) return 0;
    final doneCount = _topics.where((t) => t.done).length;
    return doneCount / _topics.length;
  }

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildRoadmapTab(),
      _buildChatTab(),
      _buildResourcesTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI DevPath', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.checklist_rounded), label: 'Roadmap'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'AI Tutor'),
          NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'Resources'),
        ],
      ),
    );
  }

  Widget _buildRoadmapTab() {
    final pct = (_progress * 100).round();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          elevation: 0,
          color: const Color(0xFF312E81),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total Progress', style: TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 4),
                Text('$pct%', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: _progress,
                  backgroundColor: Colors.white24,
                  color: const Color(0xFF34D399),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ..._topics.map(
          (t) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: CheckboxListTile(
              value: t.done,
              onChanged: (val) => setState(() => t.done = val ?? false),
              title: Text(
                t.title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  decoration: t.done ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text('${t.phase}\n${t.desc}'),
              isThreeLine: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChatTab() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _messages.length,
            itemBuilder: (_, idx) {
              final m = _messages[idx];
              return Align(
                alignment: m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  constraints: const BoxConstraints(maxWidth: 300),
                  decoration: BoxDecoration(
                    color: m.isUser ? const Color(0xFF4F46E5) : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(m.text, style: TextStyle(color: m.isUser ? Colors.white : Colors.black87)),
                ),
              );
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _chatController,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: InputDecoration(
                      hintText: 'Ask a doubt (Python, RAG, ML)...',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _sendMessage,
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResourcesTab() {
    final items = const [
      ('freeCodeCamp Python Video Course', 'https://www.youtube.com/watch?v=rfscVS0vtbw'),
      ('Official Python Tutorial', 'https://docs.python.org/3/tutorial/index.html'),
      ('Scikit-learn Getting Started', 'https://scikit-learn.org/stable/getting_started.html'),
      ('PyTorch Learn the Basics', 'https://docs.pytorch.org/tutorials/beginner/basics/intro.html'),
      ('Learn PyTorch for Deep Learning', 'https://www.learnpytorch.io/'),
      ('Gemini API Getting Started', 'https://aistudio.google.com/docs/get-started'),
      ('FastAPI Official Tutorial', 'https://fastapi.tiangolo.com/tutorial/'),
      ('Docker 101 Tutorial', 'https://www.docker.com/101-tutorial/'),
    ];

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, idx) {
        final (title, url) = items[idx];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.link_rounded, color: Color(0xFF4F46E5)),
            title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(url, style: const TextStyle(fontSize: 12)),
          ),
        );
      },
    );
  }
}
