import 'package:flutter/material.dart';

void main() {
  runApp(const PharmacyApp());
}

class PharmacyApp extends StatelessWidget {
  const PharmacyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pharmacy App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 11, // Updated to include DraggableScrollableSheet tab
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pharmacy App'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Medicines List'),
              Tab(text: 'Pharmacy Section'),
              Tab(text: 'Products Grid'),
              Tab(text: 'Internet Images'),
              Tab(text: 'Image Gallery'),
              Tab(text: 'Patient Cards'),
              Tab(text: 'Items with Dividers'),
              Tab(text: 'To-Do List'),
              Tab(text: 'Products with Buy'),
              Tab(text: 'Custom Product List'),
              Tab(text: 'Draggable Sheet'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Task1Page(),
            Task2Page(),
            Task3Page(),
            Task4Page(),
            Task5Page(),
            Task6Page(),
            Task7Page(),
            Task8Page(),
            Task9Page(),
            Task10Page(),
            Task11Page(), // Added DraggableScrollableSheet page
          ],
        ),
      ),
    );
  }
}

final List<String> productImages = [
  'https://www.shutterstock.com/shutterstock/photos/2616079457/display_1500/stock-photo-assorted-medicines-pills-capsules-and-syrup-bottles-on-white-background-2616079457.jpg',
  'https://www.sciencepharma.com/wp-content/uploads/2024/09/forms_drugs_baner_rf-scaled.jpg',
  'https://media.istockphoto.com/id/1015072450/photo/tablet-of-pills-and-syrup-medicine.jpg?s=612x612&w=0&k=20&c=r-C4g-1mXs4H8gNMH8NWUzAfALMR2NIYWEE--rqJFNs=',
  'https://st3.depositphotos.com/10179844/13406/i/1600/depositphotos_134065630-stock-photo-medications-for-the-treatment-of.jpg',
  'https://previews.123rf.com/images/ccaetano/ccaetano1203/ccaetano120300024/12777275-assorted-medical-pills-capsules-tablets-and-syrup-bottles-over-white-background.jpg',
  'https://st3.depositphotos.com/5971822/19021/i/1600/depositphotos_190210074-stock-photo-tablets-and-syrups-forms-of.jpg',
  'https://www.shutterstock.com/image-photo/different-medical-bottles-tablets-isolated-260nw-73583692.jpg',
  'https://www.shutterstock.com/image-photo/pharmaceutical-various-dosage-forms-on-260nw-2485895317.jpg',
  'https://www.shutterstock.com/image-photo/various-medicines-including-capsules-tablets-260nw-2676967557.jpg',
  'https://www.shutterstock.com/image-photo/tablet-pills-syrup-medicine-on-260nw-2333520705.jpg',
];

final List<String> productNames = [
  'Aspirin',
  'Paracetamol',
  'Ibuprofen',
  'Antacid',
  'Cough Syrup',
  'Vitamin C',
  'Bandages',
  'Antiseptic',
  'Pain Reliever',
  'Allergy Meds',
];

// Task 1: Vertical scrollable list of medicines
class Task1Page extends StatelessWidget {
  const Task1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: productNames.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(productNames[index]),
          subtitle: const Text('Available in stock'),
        );
      },
    );
  }
}

// Task 2: Pharmacy section with mixed widgets
class Task2Page extends StatelessWidget {
  const Task2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Image.network(productImages[0], height: 200, fit: BoxFit.cover),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Aspirin - Pain reliever and fever reducer.'),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Add to Cart'),
          ),
          Image.network(productImages[1], height: 200, fit: BoxFit.cover),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Paracetamol - For headaches and mild pain.'),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Add to Cart'),
          ),
          // Add more as needed
        ],
      ),
    );
  }
}

// Task 3: Products in scrollable grid
class Task3Page extends StatelessWidget {
  const Task3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemCount: productNames.length,
      itemBuilder: (context, index) {
        return Card(
          child: Column(
            children: [
              Image.network(productImages[index % productImages.length],
                  height: 100, fit: BoxFit.cover),
              Text(productNames[index]),
            ],
          ),
        );
      },
    );
  }
}

// Task 4: Images from internet in ListView
class Task4Page extends StatelessWidget {
  const Task4Page({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: productImages.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(productImages[index]),
        );
      },
    );
  }
}

// Task 5: Horizontal scrolling gallery of images
class Task5Page extends StatelessWidget {
  const Task5Page({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: productImages.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(productImages[index],
              width: 200, fit: BoxFit.cover),
        );
      },
    );
  }
}

// Task 6: Scrollable list of cards with name, email, phone
class Task6Page extends StatelessWidget {
  const Task6Page({super.key});

  final List<Map<String, String>> patients = const [
    {'name': 'John Doe', 'email': 'john@example.com', 'phone': '123-456-7890'},
    {
      'name': 'Jane Smith',
      'email': 'jane@example.com',
      'phone': '987-654-3210'
    },
    {
      'name': 'Alice Johnson',
      'email': 'alice@example.com',
      'phone': '555-555-5555'
    },
    // Add more
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: patients.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            title: Text(patients[index]['name']!),
            subtitle: Text(
                '${patients[index]['email']}\n${patients[index]['phone']}'),
          ),
        );
      },
    );
  }
}

// Task 7: Scrollable list with dividers
class Task7Page extends StatelessWidget {
  const Task7Page({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: productNames.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(productNames[index]),
        );
      },
    );
  }
}

// Task 8: Scrollable to-do list with add using TextField and button
class Task8Page extends StatefulWidget {
  const Task8Page({super.key});

  @override
  State<Task8Page> createState() => _Task8PageState();
}

class _Task8PageState extends State<Task8Page> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _todoItems = [];

  void _addItem() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _todoItems.add(_controller.text);
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Add a medication or task',
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: _addItem,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _todoItems.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(_todoItems[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Task 9: List with prices and "Buy" buttons
class Task9Page extends StatelessWidget {
  const Task9Page({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: productNames.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Image.network(productImages[index % productImages.length],
              width: 50, fit: BoxFit.cover),
          title: Text(productNames[index]),
          subtitle: Text('\$${(index + 1) * 5}.00'),
          trailing: ElevatedButton(
            onPressed: () {},
            child: const Text('Buy'),
          ),
        );
      },
    );
  }
}

// Task 10: Custom scrollable product list
class Task10Page extends StatelessWidget {
  const Task10Page({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          floating: true,
          pinned: true,
          expandedHeight: 200.0,
          flexibleSpace: FlexibleSpaceBar(
            title: Text('Custom Products'),
            background: FlutterLogo(),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => ListTile(
              title: Text(productNames[index % productNames.length]),
            ),
            childCount: 20,
          ),
        ),
      ],
    );
  }
}

// Task 11: DraggableScrollableSheet section
class Task11Page extends StatelessWidget {
  const Task11Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Center(
            child: Text('Drag the sheet below to see medicines!'),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.3,
            minChildSize: 0.1,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                color: Colors.white,
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: productNames.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Image.network(
                          productImages[index % productImages.length],
                          width: 50,
                          fit: BoxFit.cover),
                      title: Text(productNames[index]),
                      subtitle: Text('Available'),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
