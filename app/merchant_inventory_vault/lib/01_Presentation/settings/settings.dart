import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const Color _navy = Color(0xFF101C50);
const Color _muted = Color(0xFF647493);
const Color _border = Color(0xFFD5DFF0);
const Color _background = Color(0xFFFAFBFF);

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // Selected preferences
  String selectedLanguage = 'English';
  String selectedCurrency = 'INR (₹)';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,

      // App bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: _navy,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Settings',
          style: TextStyle(
            color: _navy,
            fontSize: 19.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // General Settings
            Text(
              'General',
              style: TextStyle(
                color: _navy,
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12.h),

            // Language selection
            _buildSettingsCard(
              child: ListTile(
                leading: const Icon(Icons.language, color: _muted),
                title: const Text('Language'),
                subtitle: const Text('Select application language'),

                trailing: DropdownButton<String>(
                  value: selectedLanguage,
                  underline: const SizedBox(),
                  items: const [
                    DropdownMenuItem(value: 'English', child: Text('English')),
                    DropdownMenuItem(value: 'Hindi', child: Text('Hindi')),
                    DropdownMenuItem(value: 'Hindi', child: Text('Polski')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedLanguage = value;
                      });
                    }
                  },
                ),
              ),
            ),

            SizedBox(height: 12.h),

            // Currency selection
            _buildSettingsCard(
              child: ListTile(
                leading: const Icon(Icons.currency_exchange, color: _muted),
                title: const Text('Currency'),
                subtitle: const Text('Select display currency'),

                trailing: DropdownButton<String>(
                  value: selectedCurrency,
                  underline: const SizedBox(),
                  items: const [
                    DropdownMenuItem(value: 'INR (₹)', child: Text('INR (₹)')),
                    DropdownMenuItem(
                      value: 'USD (\$)',
                      child: Text('USD (\$)'),
                    ),
                    DropdownMenuItem(value: 'EUR (€)', child: Text('EUR (€)')),
                    DropdownMenuItem(
                      value: 'PLN (zł)',
                      child: Text('PLN (zł)'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedCurrency = value;
                      });
                    }
                  },
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Data Management
            Text(
              'Data Management',
              style: TextStyle(
                color: _navy,
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 12.h),

            _buildSettingsCard(
              child: ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text(
                  'Clear All Data',
                  style: TextStyle(color: Colors.red),
                ),
                subtitle: const Text('This action cannot be undone'),
                trailing: const Icon(Icons.chevron_right, color: _muted),
                onTap: () {
                  // TODO: Confirmation dialog and clear Hive data
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable settings card
  Widget _buildSettingsCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: _border),
      ),
      child: child,
    );
  }
}
