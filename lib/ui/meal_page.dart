import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kartngo_task/ui/best_offer_screen.dart';

class MealsPage extends StatefulWidget {
  const MealsPage({super.key});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int selectedIndex = 0;
  final List<String> labels = [
    "أفضل العروض",
    "مستورد",
    "أجبان قابلة للدهن",
    "أجبان",
    "وجبات",
    "سندويتشات"
  ];

  final List<Widget> _screens = [
    const BestOffersPage(),
    const BestOffersPage(),
    const BestOffersPage(),
    const BestOffersPage(),
    const BestOffersPage(),
    const BestOffersPage(),
    const BestOffersPage(),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: labels.length, vsync: this);
    _tabController.addListener(() {
      setState(() {
        selectedIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue.shade50,
          leading: IconButton(
              onPressed: () {
                SystemNavigator.pop();
              },
              icon: const Icon(Icons.arrow_back_ios_new,
                  color: Colors.blueAccent)),
          centerTitle: true,
          title: const Text(
            "التصنيفات",
            style: TextStyle(fontSize: 36, color: Colors.blueAccent),
          ),
          actions: [
            IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search,
                    size: 26, color: Colors.blueAccent)),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: labels.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        _tabController.animateTo(index);
                      },
                      child: buildTab(labels[index], index == selectedIndex),
                    );
                  }),
            ),

            const SizedBox(height: 8),
            // Display the selected screen
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: labels.map((title) {
                  return _screens[selectedIndex];
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget buildTab(String label, bool selected) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? Colors.blue.shade100 : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (selected)
            Icon(Icons.check, size: 18, color: Colors.blue.shade700),
          if (selected) const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
                color: selected ? Colors.blue.shade700 : Colors.blue.shade900,
                fontWeight: FontWeight.bold,
                fontSize: 20),
          ),
        ],
      ),
    );
  }
}
