import 'package:flutter/material.dart';
import 'services/api_service.dart';

void main() {
  runApp(const WhisperMarks());
}

class WhisperMarks extends StatelessWidget {
  const WhisperMarks({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "WhisperMarks",
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff0d1117),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List memories = [];
  bool loading = false;

  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final categoryController = TextEditingController();
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadMemories();
  }

  Future<void> loadMemories() async {
    setState(() {
      loading = true;
    });

    try {
      memories = await ApiService.getMemories();
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      loading = false;
    });
  }
  Future<void> searchMemories(String keyword) async {
    if (keyword.trim().isEmpty) {
      await loadMemories();
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      memories = await ApiService.search(keyword);
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      loading = false;
    });
  }

  Future<void> addMemory() async {
    if (titleController.text.isEmpty ||
        contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Title and Content are required"),
        ),
      );
      return;
    }

    try {
      await ApiService.addMemory(
        titleController.text,
        contentController.text,
        categoryController.text.isEmpty
            ? ""
            : categoryController.text,
      );

      titleController.clear();
      contentController.clear();
      categoryController.clear();

      await loadMemories();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Memory Added Successfully"),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  Future<void> editMemory(Map memory) async {
    final title = TextEditingController(text: memory["title"]);
    final content = TextEditingController(text: memory["content"]);
    final category = TextEditingController(text: memory["category"]);

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Memory"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: title,
                decoration: inputDecoration("Title"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: content,
                maxLines: 4,
                decoration: inputDecoration("Content"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: category,
                decoration: inputDecoration("Category"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await ApiService.updateMemory(
                memory["id"],
                title.text,
                content.text,
                category.text,
              );

              if (!mounted) return;

              Navigator.pop(context);

              await loadMemories();
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  Future<void> deleteMemory(int id) async {
    try {
      await ApiService.deleteMemory(id);
      await loadMemories();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> summarizeCurrentText() async {
    if (contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Write some content first"),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      final summary =
          await ApiService.summarize(contentController.text);

      if (!mounted) return;

      Navigator.pop(context);

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("AI Summary"),
          content: Text(summary),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Close"),
            )
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFF181820),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Column(
          children: [
            Image.asset(
              "assets/logo.png",
              height: 70,
            ),
            const SizedBox(height: 8),
            const Text(
              "WhisperMarks",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "AI Powered Memory Assistant",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        toolbarHeight: 140,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: searchController,
                onChanged: searchMemories,
                decoration: InputDecoration(
                  hintText: "Search memories...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFF181820),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

            const SizedBox(height: 2),
          
            const SizedBox(height: 25),

            TextField(
              controller: titleController,
              decoration: inputDecoration("Memory Title"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: contentController,
              maxLines: 4,
              decoration: inputDecoration("Memory Content"),
            ),

            const SizedBox(height: 15),

          

            TextField(
              controller: categoryController,
              decoration: inputDecoration("Category"),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: addMemory,
                    icon: const Icon(Icons.add),
                    label: const Text("Add Memory"),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: summarizeCurrentText,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text("Summarize"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Saved Memories",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 5),

            Text(
              "${memories.length} Memories",
              style: const TextStyle(
                color: Colors.deepPurpleAccent,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 500,
              child: loading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : memories.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.auto_stories,
                              size: 70,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 15),
                            Text(
                              "No Memories Yet",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Start by adding your first memory.",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                          onRefresh: loadMemories,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: memories.length,
                            itemBuilder: (context, index) {
                            final memory = memories[index];

                          return Card(
                            elevation: 6,
                            shadowColor: Colors.deepPurpleAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            color: const Color(0xFF181820),
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              leading: const Icon(
                                Icons.memory,
                                color: Colors.deepPurpleAccent,
                              ),
                              title: Text(
                                memory["title"] ?? "",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 6),
                                  Text(
                                    memory["content"] ?? "",
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Category : ${memory["category"]}",
                                    style: const TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.auto_awesome,
                                      color: Colors.amber,
                                    ),
                                    onPressed: () async {
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (_) => const Center(
                                          child:
                                              CircularProgressIndicator(),
                                        ),
                                      );

                                      try {
                                        final summary =
                                            await ApiService.summarize(
                                          memory["content"],
                                        );

                                        if (!mounted) return;

                                        Navigator.pop(context);

                                        showDialog(
                                          context: context,
                                          builder: (_) => AlertDialog(
                                            title: const Text(
                                              "AI Summary",
                                            ),
                                            content: Text(summary),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                child:
                                                    const Text("Close"),
                                              ),
                                            ],
                                          ),
                                        );
                                      } catch (e) {
                                        if (!mounted) return;

                                        Navigator.pop(context);

                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content:
                                                Text(e.toString()),
                                          ),
                                        );
                                      }
                                    },
                                  ),

                                  IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.lightBlueAccent,
                                    ),
                                    onPressed: () async {
                                      await editMemory(memory);
                                    },
                                  ),

                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.redAccent,
                                    ),
                                    onPressed: () async {
                                      final confirm = await showDialog<bool>(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                          title: const Text("Delete Memory"),
                                          content: const Text(
                                            "Are you sure you want to delete this memory?",
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(context, false),
                                              child: const Text("Cancel"),
                                            ),
                                            ElevatedButton(
                                              onPressed: () => Navigator.pop(context, true),
                                              child: const Text("Delete"),
                                            ),
                                          ],
                                        ),
                                      );

                                      if (confirm == true) {
                                        await deleteMemory(memory["id"]);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    ),
  );
}

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    categoryController.dispose();
    searchController.dispose();
    super.dispose();
  }
}