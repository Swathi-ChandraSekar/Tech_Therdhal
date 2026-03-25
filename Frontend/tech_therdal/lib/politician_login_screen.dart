import 'package:flutter/material.dart';
import 'politician_dashboard_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PoliticianLoginScreen extends StatefulWidget {
const PoliticianLoginScreen({Key? key}) : super(key: key);

@override
State<PoliticianLoginScreen> createState() => _PoliticianLoginScreenState();
}

class _PoliticianLoginScreenState extends State<PoliticianLoginScreen> {
final TextEditingController nameController = TextEditingController();
final TextEditingController mlaIdController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

bool _obscurePassword = true;

// 🔴 BACKEND IP
final String baseUrl = "http://192.168.1.15:8000";

@override
void dispose() {
nameController.dispose();
mlaIdController.dispose();
passwordController.dispose();
super.dispose();
}

// ===================== LOGIN FUNCTION =====================
Future<void> _login(BuildContext context) async {
final name = nameController.text.trim();
final mlaId = mlaIdController.text.trim();
final password = passwordController.text.trim();

if (name.isEmpty || mlaId.isEmpty || password.isEmpty) {
_showSnack("Please enter Name, MLA ID and Password");
return;
}

final Uri url = Uri.parse(
"$baseUrl/api/auth/politician/login"
"?mla_id=$mlaId&password=$password",
);

try {
final response = await http.post(url);

if (response.statusCode == 200) {
final data = json.decode(response.body);

// ✅ TOKEN IS A LIST
final String token = data["token"][0];
print("POLITICIAN TOKEN: $token");

_showSnack("Login successful");

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) =>
const PoliticianDashboardScreen(isPremium: false),
),
);
} else {
final error = json.decode(response.body);
_showSnack(error["detail"] ?? "Invalid credentials");
}
} catch (e) {
_showSnack("Server not reachable");
print("ERROR: $e");
}
}

void _showSnack(String message) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
backgroundColor: const Color(0xFF7B1E3A),
content: Text(message, style: const TextStyle(color: Colors.white)),
),
);
}

// ===================== UI =====================
@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFF020617),
appBar: AppBar(
elevation: 0,
backgroundColor: Colors.transparent,
centerTitle: true,
title: const Text(
"Politician Login",
style: TextStyle(
color: Color(0xFFF5E6CC),
fontWeight: FontWeight.w600,
),
),
),
body: Center(
child: SingleChildScrollView(
padding: const EdgeInsets.all(24),
child: Container(
padding: const EdgeInsets.all(24),
decoration: BoxDecoration(
color: const Color(0xFF2A2A2E),
borderRadius: BorderRadius.circular(24),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.4),
blurRadius: 20,
offset: const Offset(0, 10),
),
],
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
const Text(
"Secure Access",
textAlign: TextAlign.center,
style: TextStyle(
color: Color(0xFFF5E6CC),
fontSize: 20,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 8),
const Text(
"Enter your official credentials",
textAlign: TextAlign.center,
style: TextStyle(color: Colors.white70),
),
const SizedBox(height: 30),

// NAME
_buildTextField(
controller: nameController,
label: "Name",
icon: Icons.person,
),

const SizedBox(height: 20),

// MLA ID
_buildTextField(
controller: mlaIdController,
label: "MLA ID",
icon: Icons.badge,
),

const SizedBox(height: 20),

// PASSWORD
_buildTextField(
controller: passwordController,
label: "Password",
icon: Icons.lock,
obscureText: _obscurePassword,
suffix: IconButton(
icon: Icon(
_obscurePassword
? Icons.visibility
    : Icons.visibility_off,
color: const Color(0xFFF5E6CC),
),
onPressed: () {
setState(() {
_obscurePassword = !_obscurePassword;
});
},
),
),

const SizedBox(height: 30),

// LOGIN BUTTON
ElevatedButton(
onPressed: () => _login(context),
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF0D47A1),
padding: const EdgeInsets.symmetric(vertical: 16),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(14),
),
),
child: const Text(
"LOGIN",
style: TextStyle(
color: Color(0xFFF5E6CC),
fontSize: 16,
fontWeight: FontWeight.bold,
letterSpacing: 1,
),
),
),
],
),
),
),
),
);
}

Widget _buildTextField({
required TextEditingController controller,
required String label,
required IconData icon,
bool obscureText = false,
Widget? suffix,
}) {
return TextField(
controller: controller,
obscureText: obscureText,
style: const TextStyle(color: Color(0xFFF5E6CC)),
decoration: InputDecoration(
labelText: label,
labelStyle: const TextStyle(color: Colors.white70),
prefixIcon: Icon(icon, color: const Color(0xFFF5E6CC)),
suffixIcon: suffix,
filled: true,
fillColor: const Color(0xFF1C1B1F),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(14),
borderSide: BorderSide.none,
),
),
);
}
}
