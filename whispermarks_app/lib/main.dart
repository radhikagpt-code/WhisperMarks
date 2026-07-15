import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const WhisperMarksApp());
}

class WhisperMarksApp extends StatelessWidget {
  const WhisperMarksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WhisperMarks',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> memories = const [
    {
      "title": "DBMS Assignment",
      "category": "Education",
    },
    {
      "title": "Hackathon Tomorrow",
      "category": "Work",
    },
    {
      "title": "Buy Groceries",
      "category": "Shopping",
    },
    {
      "title": "Gym at 6 PM",
      "category": "Health",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "WhisperMarks",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.mic),
        label: const Text("Remember"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [

            TextField(
              decoration: InputDecoration(
                hintText: "Search memories...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(.5),
                    blurRadius: 40,
                    spreadRadius: 8,
                  )
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.auto_awesome,
                  size: 70,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Recent Memories",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: memories.length,
                itemBuilder: (context, index) {

                  final memory = memories[index];

                  return Card(
                    color: Colors.white10,
                    margin: const EdgeInsets.only(bottom: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.deepPurple,
                        child: Text(
                          memory["category"]![0],
                        ),
                      ),
                      title: Text(memory["title"]!),
                      subtitle: Text(memory["category"]!),
                      trailing: const Icon(Icons.arrow_forward_ios,size:16),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}