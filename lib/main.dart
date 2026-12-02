import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/task_model.dart';
import 'providers/task_provider.dart';

void main() {
  runApp(const DaftarTugasMahasiswaApp());
}

class DaftarTugasMahasiswaApp extends StatelessWidget {
  const DaftarTugasMahasiswaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TaskProvider>(
      create: (context) => TaskProvider(),
      child: MaterialApp(
        title: 'Daftar Tugas Mahasiswa - Provider',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF4A3B63),
            primary: const Color(0xFF4A3B63),
            secondary: const Color(0xFFF6C644),
          ),
          scaffoldBackgroundColor: const Color(0xFFF7F7FA),
          useMaterial3: true,
        ),
        home: const StudentTaskDashboard(),
      ),
    );
  }
}

class StudentTaskDashboard extends StatefulWidget {
  const StudentTaskDashboard({super.key});

  @override
  State<StudentTaskDashboard> createState() => _StudentTaskDashboardState();
}

class _StudentTaskDashboardState extends State<StudentTaskDashboard> {
  final TextEditingController _controller = TextEditingController();
  String _selectedCourse = 'Mobile Programming';

  final List<String> _courses = [
    'Mobile Programming',
    'Basis Data',
    'Rekayasa Perangkat Lunak',
    'Jaringan Komputer',
    'Umum',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submitTask(BuildContext context) {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      context.read<TaskProvider>().addTask(text, course: _selectedCourse);
      _controller.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      appBar: isWide
          ? null
          : AppBar(
              backgroundColor: const Color(0xFF4A3B63),
              title: const Text(
                'Daftar Tugas Mahasiswa',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
      body: Row(
        children: [
          // Sidebar kiri
          if (isWide)
            Container(
              width: 230,
              color: const Color(0xFF4A3B63),
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0xFFEC7A7A),
                        child: Icon(Icons.school_rounded, color: Colors.white),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Mahasiswa\nPortal',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                  _buildNavItem(Icons.dashboard_rounded, 'Dashboard', true),
                  _buildNavItem(Icons.assignment_outlined, 'Mata Kuliah', false),
                  _buildNavItem(Icons.calendar_today_outlined, 'Jadwal Kuliah', false),
                  _buildNavItem(Icons.bar_chart_rounded, 'Progres Studi', false),
                  _buildNavItem(Icons.settings_outlined, 'Pengaturan', false),
                  const Spacer(),
                  const Divider(color: Colors.white24),
                  _buildNavItem(Icons.info_outline, 'Pertemuan 5: Provider', false),
                ],
              ),
            ),

          // Konten Utama
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Daftar Tugas Mahasiswa',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF23202A),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Manajemen State dengan Provider • Advanced Mobile Programming',
                                style: TextStyle(color: Colors.black54, fontSize: 13),
                              ),
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: Color(0xFFF6C644),
                            child: Icon(Icons.person, color: Color(0xFF4A3B63)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Banner
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEC7A7A),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFEC7A7A).withValues(alpha: 0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Consumer<TaskProvider>(
                          builder: (context, provider, _) {
                            return Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Semangat Kuliah!',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'Kamu memiliki ${provider.pendingTasks} tugas belum selesai dari total ${provider.totalTasks} tugas.',
                                        style: const TextStyle(color: Colors.white, fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 36),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Ringkasan Statistik
                      Consumer<TaskProvider>(
                        builder: (BuildContext context, TaskProvider provider, Widget? child) {
                          return Row(
                            children: [
                              _buildStatCard('Total Tugas', provider.totalTasks.toString(), const Color(0xFF4A3B63), Icons.list_alt_rounded),
                              const SizedBox(width: 14),
                              _buildStatCard('Tugas Selesai', provider.completedTasks.toString(), const Color(0xFF2E7D32), Icons.check_circle_rounded),
                              const SizedBox(width: 14),
                              _buildStatCard('Belum Selesai', provider.pendingTasks.toString(), const Color(0xFFE65100), Icons.pending_actions_rounded),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 24),

                      // Form Tambah Tugas
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF6C644).withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _selectedCourse,
                                  style: const TextStyle(
                                    color: Color(0xFF4A3B63),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                  items: _courses.map((String course) {
                                    return DropdownMenuItem<String>(
                                      value: course,
                                      child: Text(course),
                                    );
                                  }).toList(),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      setState(() {
                                        _selectedCourse = newValue;
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                decoration: const InputDecoration(
                                  hintText: 'Masukkan judul tugas kuliah baru...',
                                  border: InputBorder.none,
                                ),
                                onSubmitted: (_) => _submitTask(context),
                              ),
                            ),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4A3B63),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              onPressed: () => _submitTask(context),
                              icon: const Icon(Icons.add, size: 18),
                              label: const Text('Tambah'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Daftar Tugas
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Daftar Tugas Kuliah',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF23202A),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF6C644),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'In-Memory Provider',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4A3B63),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      Consumer<TaskProvider>(
                        builder: (BuildContext context, TaskProvider provider, Widget? child) {
                          final List<Task> tasks = provider.tasks;
                          if (tasks.isEmpty) {
                            return Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(36),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: const Center(
                                child: Text(
                                  'Belum ada tugas kuliah. Tambahkan tugas baru melalui form di atas!',
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                            );
                          }

                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: tasks.length,
                            itemBuilder: (context, index) {
                              final Task task = tasks[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: task.isDone
                                        ? Colors.green.shade200
                                        : const Color(0xFF4A3B63).withValues(alpha: 0.12),
                                  ),
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                  leading: Checkbox(
                                    activeColor: const Color(0xFF4A3B63),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                    value: task.isDone,
                                    onChanged: (_) {
                                      provider.toggleTask(task.id);
                                    },
                                  ),
                                  title: Text(
                                    task.title,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      decoration: task.isDone ? TextDecoration.lineThrough : null,
                                      color: task.isDone ? Colors.grey : const Color(0xFF23202A),
                                    ),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF4A3B63).withValues(alpha: 0.1),
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            task.course,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF4A3B63),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          task.isDone ? 'Selesai' : 'Belum Selesai',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: task.isDone ? Colors.green : const Color(0xFFEC7A7A),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFEC7A7A)),
                                    tooltip: 'Hapus Tugas',
                                    onPressed: () {
                                      provider.deleteTask(task.id);
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.white.withValues(alpha: 0.15) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        dense: true,
        leading: Icon(icon, color: isActive ? const Color(0xFFF6C644) : Colors.white70, size: 20),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white70,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 14,
          ),
        ),
        onTap: () {},
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
                  ),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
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