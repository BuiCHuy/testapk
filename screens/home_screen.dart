import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isTripActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1e3a8a),
        title: const Text(
          'Trip Safety',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevation: 2,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Status Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isTripActive
                        ? const Color(0xFFfef3c7) // Vàng nhẹ
                        : const Color(0xFFe0f2fe), // Xanh nhạt
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isTripActive
                          ? const Color(0xFFd97706)
                          : const Color(0xFF0284c7),
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        isTripActive ? 'Chuyến đi đang hoạt động' : 'Sẵn sàng bắt đầu',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isTripActive
                              ? const Color(0xFF92400e)
                              : const Color(0xFF0c4a6e),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isTripActive
                            ? 'Bạn đang trong một chuyến đi được theo dõi'
                            : 'Bắt đầu một chuyến đi mới để được bảo vệ',
                        style: const TextStyle(fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Main Actions
                if (!isTripActive) ...[
                  // Start Trip Button
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/start_trip');
                    },
                    icon: const Icon(Icons.navigation, size: 28),
                    label: const Text(
                      'Bắt đầu Chuyến đi',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1e3a8a),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                  ),
                  const SizedBox(height: 16),
                ] else ...[
                  // Active Trip Status
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/active_trip');
                    },
                    icon: const Icon(Icons.schedule, size: 28),
                    label: const Text(
                      'Xem Chuyến đi',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFd97706),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Panic Button - Always Visible (Large and Red)
                Container(
                  width: double.infinity,
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFdc2626).withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      _showPanicConfirmation(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFdc2626), // Đỏ tươi
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 8,
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.warning, size: 40),
                        SizedBox(height: 8),
                        Text(
                          'NÚT HOẢNG LOẠN',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Additional Actions Grid
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildActionCard(
                      context,
                      icon: Icons.contacts,
                      label: 'Liên lạc\nKhẩn cấp',
                      color: const Color(0xFF0891b2),
                      onTap: () {
                        Navigator.pushNamed(context, '/emergency_contacts');
                      },
                    ),
                    _buildActionCard(
                      context,
                      icon: Icons.settings,
                      label: 'Cài đặt',
                      color: const Color(0xFF6b7280),
                      onTap: () {
                        Navigator.pushNamed(context, '/settings');
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(
      BuildContext context, {
        required IconData icon,
        required String label,
        required Color color,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPanicConfirmation(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Kích hoạt Báo động?'),
          content: const Text(
            'Bạn sắp gửi cảnh báo đến tất cả liên lạc khẩn cấp của bạn.\n\nHãy chắc chắn rằng bạn thực sự cần trợ giúp.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Cảnh báo đã được gửi!'),
                    backgroundColor: Color(0xFFdc2626),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFdc2626),
              ),
              child: const Text('Gửi Báo động'),
            ),
          ],
        );
      },
    );
  }
}