import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String safePIN = '1234';
  String duressPin = '9119';
  bool enableNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1e3a8a),
        title: const Text('Cài đặt'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PIN Settings Section
                _buildSectionTitle('Cài đặt Mã PIN'),
                const SizedBox(height: 12),

                // Safe PIN Card
                _buildPinCard(
                  title: 'Mã PIN An toàn',
                  description: 'Để xác nhận bạn đã an toàn',
                  pin: safePIN,
                  onTap: () => _showPinChangeDialog('Mã PIN An toàn'),
                ),
                const SizedBox(height: 12),

                // Duress PIN Card
                _buildPinCard(
                  title: 'Mã PIN Bị ép buộc',
                  description: 'Kích hoạt cảnh báo ngầm khi bị ép buộc',
                  pin: duressPin,
                  isDuress: true,
                  onTap: () => _showPinChangeDialog('Mã PIN Bị ép buộc', isDuress: true),
                ),
                const SizedBox(height: 32),

                // Security Section
                _buildSectionTitle('Bảo mật'),
                const SizedBox(height: 12),

                // Biometric Option
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFf3f4f6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFe5e7eb),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.fingerprint, color: Color(0xFF1e3a8a)),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Xác thực Sinh trắc học',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Dùng vân tay hoặc khuôn mặt để xác nhận',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6b7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: true,
                        onChanged: (value) {},
                        activeColor: const Color(0xFF1e3a8a),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Notifications Section
                _buildSectionTitle('Thông báo'),
                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFf3f4f6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFe5e7eb),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.notifications, color: Color(0xFF1e3a8a)),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bật Thông báo',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Nhận cảnh báo khẩn cấp',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6b7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: enableNotifications,
                        onChanged: (value) {
                          setState(() => enableNotifications = value);
                        },
                        activeColor: const Color(0xFF1e3a8a),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Stealth Activation Info
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFfef3c7),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFd97706),
                      width: 1,
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kích hoạt Ẩn (Stealth)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF92400e),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Bấm nút nguồn 5 lần nhanh để kích hoạt báo động ngầm mà không ai phát hiện.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF92400e),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1e3a8a),
      ),
    );
  }

  Widget _buildPinCard({
    required String title,
    required String description,
    required String pin,
    bool isDuress = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDuress ? const Color(0xFFfee2e2) : const Color(0xFFe0f2fe),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDuress
                ? const Color(0xFFfca5a5)
                : const Color(0xFF0284c7),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.lock,
              color: isDuress ? const Color(0xFFdc2626) : const Color(0xFF0284c7),
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDuress
                          ? const Color(0xFFdc2626)
                          : const Color(0xFF0284c7),
                    ),
                  ),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6b7280),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      pin,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Courier',
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.edit, color: Color(0xFF6b7280)),
          ],
        ),
      ),
    );
  }

  void _showPinChangeDialog(String title, {bool isDuress = false}) {
    showDialog(
      context: context,
      builder: (context) {
        String newPin = '';
        return AlertDialog(
          title: Text('Thay đổi $title'),
          content: TextField(
            maxLength: 4,
            keyboardType: TextInputType.number,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Mã PIN mới',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onChanged: (value) => newPin = value,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                if (newPin.length == 4) {
                  setState(() {
                    if (isDuress) {
                      duressPin = newPin;
                    } else {
                      safePIN = newPin;
                    }
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Mã PIN đã được cập nhật!'),
                      backgroundColor: Color(0xFF10b981),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1e3a8a),
              ),
              child: const Text('Cập nhật'),
            ),
          ],
        );
      },
    );
  }
}