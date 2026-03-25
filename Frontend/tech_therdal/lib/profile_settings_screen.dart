import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  bool notificationsEnabled = true;

  final TextEditingController nameController =
  TextEditingController(text: "Citizen User");
  final TextEditingController emailController =
  TextEditingController(text: "citizen@email.com");
  final TextEditingController locationController =
  TextEditingController(text: "Ward 3 - Velachery");

  // Tech Therdal logo colors
  static const Color ttBlue = Color(0xFF1E4ED8);
  static const Color ttOrange = Color(0xFFF59E0B);
  static const Color ttGreen = Color(0xFF16A34A);
  static const Color ttWhite = Color(0xFFFFFFFF);

  // Dark theme neutrals
  static const Color darkBg = Color(0xFF0F172A);
  static const Color cardBg = Color(0xFF1E293B);
  static const Color textSoft = Color(0xFFE5E7EB);

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  // Load saved profile and preferences
  Future<void> _loadProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      nameController.text = prefs.getString('name') ?? "Citizen User";
      emailController.text = prefs.getString('email') ?? "citizen@email.com";
      locationController.text =
          prefs.getString('location') ?? "Ward 3 - Velachery";
      notificationsEnabled = prefs.getBool('notifications') ?? true;
    });
  }

  // Save profile and preferences
  Future<void> _saveProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', nameController.text);
    await prefs.setString('email', emailController.text);
    await prefs.setString('location', locationController.text);
    await prefs.setBool('notifications', notificationsEnabled);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile changes saved!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        title: const Text(
          "Profile & Settings",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: textSoft,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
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
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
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
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: ttWhite,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          emailController.text,
                          style: TextStyle(fontSize: 14, color: textSoft),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          locationController.text,
                          style: TextStyle(fontSize: 14, color: textSoft),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ✏️ Edit Profile
            const Text(
              "Edit Profile",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: ttWhite,
              ),
            ),
            const SizedBox(height: 12),
            _inputField("Name", nameController),
            _inputField("Email", emailController),
            _inputField("Location", locationController),

            const SizedBox(height: 24),

            // ⚙️ Preferences
            const Text(
              "Preferences",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: ttWhite,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: cardBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: SwitchListTile(
                title: const Text(
                  "Enable Notifications",
                  style: TextStyle(color: ttWhite, fontSize: 15),
                ),
                activeColor: ttOrange,
                value: notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    notificationsEnabled = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            // 💾 Save Button
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text(
                  "Save Changes",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ttGreen,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _saveProfile,
              ),
            ),

            const SizedBox(height: 20),

            // 🔴 Logout Button
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ttOrange,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Logged out successfully"),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // ℹ️ AI Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.smart_toy, color: ttBlue),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "AI Role: Personalizes your dashboard, improves notifications, and adapts content to your preferences.",
                      style: TextStyle(color: textSoft, fontSize: 14),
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

  // ✅ Input Field
  Widget _inputField(String label, TextEditingController controller) {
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
