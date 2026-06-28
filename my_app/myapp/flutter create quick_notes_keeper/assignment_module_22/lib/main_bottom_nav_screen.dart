import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'update_profile_screen.dart';
import 'task_provider.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});

  @override
  State<MainBottomNavScreen> createState() => _MainBottomNavScreenState();
}

class _MainBottomNavScreenState extends State<MainBottomNavScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchCurrentTasks();
    });
  }

  void _fetchCurrentTasks() {
    final provider = Provider.of<TaskProvider>(context, listen: false);
    if (_selectedIndex == 0) provider.fetchTasks('New');
    if (_selectedIndex == 1) provider.fetchTasks('Completed');
    if (_selectedIndex == 2) provider.fetchTasks('Canceled');
    if (_selectedIndex == 3) provider.fetchTasks('Progress');
  }

  List<Widget> _getScreens(TaskProvider provider) {
    return [
      _buildTaskListView(
        "New Task",
        Colors.blue,
        provider.tasks,
        provider.isLoading,
      ),
      _buildTaskListView(
        "Completed",
        Colors.green,
        provider.tasks,
        provider.isLoading,
      ),
      _buildTaskListView(
        "Canceled",
        const Color(0xFFE55555),
        provider.tasks,
        provider.isLoading,
      ),
      _buildTaskListView(
        "Progress",
        Colors.purple,
        provider.tasks,
        provider.isLoading,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70.0),
        child: AppBar(
          backgroundColor: const Color(0xFF00B074),
          automaticallyImplyLeading: false,
          title: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const UpdateProfileScreen(),
                ),
              );
            },
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Color(0xFF00B074), size: 28),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Rabbil Hasan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'test@gmail.com',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),

      body: RefreshIndicator(
        onRefresh: () async {
          _fetchCurrentTasks();
        },
        child: _getScreens(taskProvider)[_selectedIndex],
      ),

      bottomNavigationBar: Container(
        height: 65,
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          children: [
            _buildNavItem(0, Icons.document_scanner_outlined, 'New Task'),
            _buildNavItem(1, Icons.check_circle_outline, 'Completed'),
            _buildNavItem(2, Icons.cancel_presentation_outlined, 'Canceled'),
            _buildNavItem(3, Icons.cached_sharp, 'Progress'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
          _fetchCurrentTasks();
        },
        child: Container(
          color: isSelected ? const Color(0xFF00B074) : Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black54,
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaskListView(
    String status,
    Color badgeColor,
    List<dynamic> taskList,
    bool isLoading,
  ) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF00B074)),
      );
    }

    if (taskList.isEmpty) {
      return const Center(
        child: Text(
          "No Tasks Found!",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return Container(
      color: const Color(0xFFFAFAFA),
      child: ListView.builder(
        itemCount: taskList.length,
        padding: const EdgeInsets.all(12.0),
        itemBuilder: (context, index) {
          final task = taskList[index];

          return Card(
            color: Colors.white,
            elevation: 0,
            margin: const EdgeInsets.symmetric(vertical: 6.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task['title'] ?? 'No Title',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    task['description'] ?? 'No Description',
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Date: ${task['createdDate'] ?? ''}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.edit_note,
                              color: Colors.teal,
                              size: 24,
                            ),
                            onPressed: () {},
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete_forever_outlined,
                              color: Colors.redAccent,
                              size: 22,
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
