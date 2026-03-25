import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PoliticianProfileSettingsScreen extends StatefulWidget {
  const PoliticianProfileSettingsScreen({super.key});

  @override
  State<PoliticianProfileSettingsScreen> createState() =>
      _PoliticianProfileSettingsScreenState();
}

class _PoliticianProfileSettingsScreenState
    extends State<PoliticianProfileSettingsScreen> {
  bool notificationsEnabled = true;
  bool darkModeEnabled = true;

  final TextEditingController nameController =
  TextEditingController(text: "Politician Name");
  final TextEditingController emailController =
  TextEditingController(text: "politician@email.com");
  final TextEditingController constituencyController =
  TextEditingController(text: "Constituency - Chennai");

  // 🎨 Tech Therdal colors
  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color ttGreen = Color(0xFF16A34A);
  static const Color ttWhite = Color(0xFFFFFFFF);

  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nameController.text =
          prefs.getString('pol_name') ?? "Politician Name";
      emailController.text =
          prefs.getString('pol_email') ?? "politician@email.com";
      constituencyController.text =
          prefs.getString('pol_constituency') ??
              "Constituency - Chennai";
      notificationsEnabled =
          prefs.getBool('pol_notifications') ?? true;
      darkModeEnabled = prefs.getBool('pol_darkMode') ?? true;
    });
  }

  Future<void> _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('pol_name', nameController.text);
    await prefs.setString('pol_email', emailController.text);
    await prefs.setString(
        'pol_constituency', constituencyController.text);
    await prefs.setBool(
        'pol_notifications', notificationsEnabled);
    await prefs.setBool('pol_darkMode', darkModeEnabled);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile saved successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        title: const Text("Profile & Settings"),
        backgroundColor: darkBg,
        foregroundColor: ttWhite,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 Profile Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: ttBlue,
                    child: Text(
                      nameController.text[0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 28,
                        color: ttWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nameController.text,
                          style: const TextStyle(
                              color: ttWhite,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(emailController.text,
                            style: const TextStyle(color: textSoft)),
                        const SizedBox(height: 4),
                        Text(constituencyController.text,
                            style: const TextStyle(color: textSoft)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ✏️ Edit Section
            _sectionTitle("Edit Profile"),
            _input("Name", nameController),
            _input("Email", emailController),
            _input("Constituency", constituencyController),

            const SizedBox(height: 24),

            // ⚙️ Preferences
            _sectionTitle("Preferences"),
            Card(
              color: cardBg,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text(
                      "Enable Notifications",
                      style: TextStyle(color: ttWhite),
                    ),
                    activeColor: ttOrange,
                    value: notificationsEnabled,
                    onChanged: (v) =>
                        setState(() => notificationsEnabled = v),
                  ),
                  const Divider(color: Colors.white24, height: 0),
                  SwitchListTile(
                    title: const Text(
                      "Dark Mode",
                      style: TextStyle(color: ttWhite),
                    ),
                    activeColor: ttOrange,
                    value: darkModeEnabled,
                    onChanged: (v) =>
                        setState(() => darkModeEnabled = v),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 💾 Save Button
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text("Save Changes"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ttGreen,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 16),
                ),
                onPressed: _saveProfile,
              ),
            ),

            const SizedBox(height: 20),

            // ℹ️ Info
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Dashboard data is customized based on your constituency, "
                    "party selection, and engagement settings.",
                style: TextStyle(color: textSoft),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
            color: ttWhite, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _input(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: ttWhite),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: textSoft),
          filled: true,
          fillColor: cardBg,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
