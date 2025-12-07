
import 'dart:math';
import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  final List<Map<String, String>> words = [
    {
      "english" : "Lion",
      "arabic" : "أسد",
    },
    {
      "english" : "Cat",
      "arabic" : "قطة",
    },
    {
      "english" : "Dog",
      "arabic" : "كلب",
    },
    {
      "english" : "Tiger",
      "arabic" : "نمر",
    },
    {
      "english" : "Cow",
      "arabic" : "بقرة",
    },
    {
      "english" : "Camel",
      "arabic" : "جمل",
    },
    {
      "english" : "Horse",
      "arabic" : "حصان",
    },
    {
      "english" : "Monkey",
      "arabic" : "قرد",
    },
    {
      "english" : "Giraffe",
      "arabic" : "زرافة",
    },
    {
      "english" : "Elephant",
      "arabic" : "فيل",
    },
    {
      "english" : "Red",
      "arabic" : "أحمر",
    },
    {
      "english" : "Blue",
      "arabic" : "أزرق",
    },
    {
      "english" : "Yellow",
      "arabic" : "أصفر",
    },
    {
      "english" : "Green",
      "arabic" : "أخضر",
    },
    {
      "english" : "Black",
      "arabic" : "أسود",
    },
    {
      "english" : "White",
      "arabic" : "أبيض",
    },
    {
      "english" : "Brown",
      "arabic" : "بني",
    },
    {
      "english" : "Orange",
      "arabic" : "برتقالي",
    },
    {
      "english" : "Pink",
      "arabic" : "وردي",
    },
    {
      "english" : "Purple",
      "arabic" : "بنفسجي",
      
    },
    {
      "english": "Apple",
      "arabic": "تفاحة",
    },
    {
      "english": "Banana",
      "arabic": "موز",
    },
    {
      "english": "Orange",
      "arabic": "برتقال",
    },
    {
      "english": "Grapes",
      "arabic": "عنب",
    },
    {
      "english": "Mango",
      "arabic": "مانجو",
    },
    {
      "english": "Pineapple",
      "arabic": "أناناس",
    },
    {
      "english": "Strawberry",
      "arabic": "فراولة",
    },
    {
      "english": "Watermelon",
      "arabic": "بطيخ",
    },
    {
      "english": "Kiwi",
      "arabic": "كيوي",
    },
    {
      "english": "Lemon",
      "arabic": "ليمون",
    },
    {
    "number" : "1",
    "english": "One",
    "arabic": "واحد",
  },
  {
    "number" : "2",
    "english": "Two",
    "arabic": "اثنان",
  },
  {
    "number" : "3",
    "english": "Three", 
    "arabic": "ثلاثة",
  },
  {
    "number" : "4",
    "english": "Four", 
    "arabic": "أربعة",
  },
  {
    "number" : "5",
    "english": "Five", 
    "arabic": "خمسة",
  },
  {
    "number" : "6",
    "english": "Six", 
    "arabic": "ستة",
  },
  {
    "number" : "7",
    "english": "Seven", 
    "arabic": "سبعة",
  },
  {
    "number" : "8",
    "english": "Eight", 
    "arabic": "ثمانية",
  },
  {
    "number" : "9",
    "english": "Nine", 
    "arabic": "تسعة",
  },
  {
    "number" : "10",
    "english": "Ten", 
    "arabic": "عشرة",
  },
  {
    "number" : "11",
    "english": "Eleven", 
    "arabic": "أحد عشر",
  },
  {
    "number" : "12",
    "english": "Twelve", 
    "arabic": "اثنا عشر",
  },
  {
    "number" : "13",
    "english": "Thirteen", 
    "arabic": "ثلاثة عشر",
  },
  {
    "number" : "14",
    "english": "Fourteen", 
    "arabic": "أربعة عشر",
  },
  {
    "number" : "15",
    "english": "Fifteen", 
    "arabic": "خمسة عشر",
  },
  {
    "number" : "16",
    "english": "Sixteen", 
    "arabic": "ستة عشر",
  },
  {
    "number" : "17",
    "english": "Seventeen", 
    "arabic": "سبعة عشر",
  },
  {
    "number" : "18",
    "english": "Eighteen", 
    "arabic": "ثمانية عشر",
  },
  {
    "number" : "19",
    "english": "Nineteen", 
    "arabic": "تسعة عشر",
  },
  {
    "number" : "20",
    "english": "Twenty", 
    "arabic": "عشرون",
  },
];

  QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late Map<String, String> currentQuestion;
  late List<String> options;
  int score = 0;
  int questionIndex = 0;

  @override
  void initState() {
    super.initState();
    loadNewQuestion();
  }

  void loadNewQuestion() {
    final random = Random();

    // اختيار كلمة عشوائية
    currentQuestion = widget.words[random.nextInt(widget.words.length)];

    // توليد خيارات
    options = [];
    options.add(currentQuestion["arabic"]!);

    while (options.length < 3) {
      var randomWord = widget.words[random.nextInt(widget.words.length)];
      if (!options.contains(randomWord["arabic"])) {
        options.add(randomWord["arabic"]!);
      }
    }

    // خلط الخيارات
    options.shuffle();
  }

  void checkAnswer(String answer) {
    bool isCorrect = answer == currentQuestion["arabic"];

    if (isCorrect) score++;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isCorrect ? "✔ إجابة صحيحة" : "❌ إجابة خاطئة"),
        content: Text("المعنى الصحيح هو: ${currentQuestion['arabic']}"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              setState(() {
                questionIndex++;
                loadNewQuestion();
              });
            },
            child: const Text("التالي"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background.jpeg"),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.white.withOpacity(0.2),
            BlendMode.dstATop
          )
        )
      ),
      child: Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            'Quiz',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),        
        backgroundColor: const Color.fromARGB(88, 96, 125, 139),
      ),
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "What is the meaning of:",
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              currentQuestion["english"]!,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 30),

            // خيارات الإجابات
            ...options.map((option) {
              return ElevatedButton(
                onPressed: () => checkAnswer(option),
                child: Text(option, style: TextStyle(fontSize: 20)),
              );
            }),

            const Spacer(),

            Text(
              "Score: $score",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.white),
            )
          ],
        ),
      ),
    )
    );
  }
}
