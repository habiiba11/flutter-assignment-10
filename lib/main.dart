import 'package:flutter/material.dart';

const Color gold = Color(0xFFB7935F);
const Color darkBrown = Color(0xFF202020);

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islami',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBrown,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
      ),
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int page = 0;

  final List<String> titles = [
    'Welcome To Islami',
    'Welcome To Islami',
    'Reading the Quran',
    'Bearish',
    'Holy Quran Radio',
  ];

  final List<String> texts = [
    'We Are Very Excited To Have You In Our Community',
    'We Are Very Excited To Have You In Our Community',
    'Read, and your Lord is the Most Generous',
    'Praise the name of your Lord, the Most High',
    'You can listen to the Holy Quran Radio through the application for free and easily',
  ];

  final List<IconData> icons = [
    Icons.mosque,
    Icons.mosque,
    Icons.menu_book,
    Icons.radio_button_checked,
    Icons.radio,
  ];

  void next() {
    if (page == titles.length - 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void back() {
    controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Text(
              'Islami',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: gold,
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: titles.length,
                onPageChanged: (value) {
                  setState(() {
                    page = value;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icons[index], size: 150, color: gold),
                        const SizedBox(height: 32),
                        Text(
                          titles[index],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: gold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          texts[index],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 80,
                    child: page > 0
                        ? TextButton(onPressed: back, child: const Text('Back'))
                        : null,
                  ),
                  Row(
                    children: List.generate(titles.length, (index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: page == index ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: page == index ? gold : Colors.grey,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  SizedBox(
                    width: 80,
                    child: TextButton(
                      onPressed: next,
                      child: Text(page == titles.length - 1 ? 'Finish' : 'Next'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 2;

  final List<Widget> tabs = const [
    PlaceholderTab(text: 'Quran'),
    PlaceholderTab(text: 'Hadeth'),
    SebhaTab(),
    PlaceholderTab(text: 'Radio'),
    PlaceholderTab(text: 'Time'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: tabs[currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: gold,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Quran'),
          BottomNavigationBarItem(icon: Icon(Icons.auto_stories), label: 'Hadeth'),
          BottomNavigationBarItem(icon: Icon(Icons.circle_outlined), label: 'Sebha'),
          BottomNavigationBarItem(icon: Icon(Icons.radio), label: 'Radio'),
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: 'Time'),
        ],
      ),
    );
  }
}

class PlaceholderTab extends StatelessWidget {
  final String text;

  const PlaceholderTab({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(text, style: const TextStyle(fontSize: 24, color: gold)),
    );
  }
}

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  final List<String> azkar = ['سبحان الله', 'الحمد لله', 'الله أكبر'];
  int zikrIndex = 0;
  int count = 0;
  double turns = 0;

  void tap() {
    setState(() {
      count++;
      turns += 1 / 33;
      if (count == 33) {
        count = 0;
        zikrIndex = (zikrIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        const Text(
          'Islami',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: gold),
        ),
        const SizedBox(height: 24),
        const Text(
          'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى',
          style: TextStyle(fontSize: 24),
        ),
        const Spacer(),
        GestureDetector(
          onTap: tap,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedRotation(
                turns: turns,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: gold, width: 10),
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    azkar[zikrIndex],
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('$count', style: const TextStyle(fontSize: 28, color: gold)),
                ],
              ),
            ],
          ),
        ),
        const Spacer(),
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text('Tap the circle to count', style: TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }
}
