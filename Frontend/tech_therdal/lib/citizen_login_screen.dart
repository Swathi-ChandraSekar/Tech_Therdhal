import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'citizen_dashboard_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'data/config.dart';

class CitizenLoginScreen extends StatefulWidget {
const CitizenLoginScreen({Key? key}) : super(key: key);

@override
State<CitizenLoginScreen> createState() => _CitizenLoginScreenState();
}

class _CitizenLoginScreenState extends State<CitizenLoginScreen> {
final TextEditingController voterIdController = TextEditingController();
final TextEditingController dobController = TextEditingController();
final DateFormat dateFormat = DateFormat("dd/MM/yyyy");


@override
void dispose() {
voterIdController.dispose();
dobController.dispose();
super.dispose();
}

// ===================== LOGIN FUNCTION =====================
Future<void> _login(BuildContext context) async {
final voterId = voterIdController.text.trim();
final dobText = dobController.text.trim();

if (voterId.isEmpty || dobText.length != 10) {
_showSnack("Please enter Voter ID and DOB");
return;
}

final DateTime? dob = _parseDob(dobText);
if (dob == null) {
_showSnack("Enter a valid Date of Birth");
return;
}

final int age = _calculateAge(dob);
if (age < 18) {
_showSnack("You must be at least 18 years old");
return;
}

final String formattedDob =
"${dob.year.toString().padLeft(4, '0')}-"
"${dob.month.toString().padLeft(2, '0')}-"
"${dob.day.toString().padLeft(2, '0')}";

final Uri url = Uri.parse(
"$baseUrl/api/auth/citizen/login"
"?voter_id=$voterId&dob=$formattedDob",
);

try {
final response = await http.post(url);

if (response.statusCode == 200) {
final data = json.decode(response.body);
final String token = data["token"];

print("JWT TOKEN: $token");

_showSnack("Login successful");

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) => const CitizenDashboardScreen(),
),
);
} else {
final error = json.decode(response.body);
_showSnack(error["detail"] ?? "Invalid login details");
}
} catch (e) {
_showSnack("Server not reachable");
print("ERROR: $e");
}
}

// ===================== HELPERS =====================
DateTime? _parseDob(String dob) {
try {
final parts = dob.split('/');
final date = DateTime(
int.parse(parts[2]),
int.parse(parts[1]),
int.parse(parts[0]),
);
return date;
} catch (_) {
return null;
}
}

int _calculateAge(DateTime dob) {
final today = DateTime.now();
int age = today.year - dob.year;
if (today.month < dob.month ||
(today.month == dob.month && today.day < dob.day)) {
age--;
}
return age;
}

void _showSnack(String message) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(

backgroundColor: const Color(0xFF7B1E3A),
content: Text(message, style: const TextStyle(color: Colors.white)),
),
);
}

Future<void> _pickDate(BuildContext context) async {
FocusScope.of(context).unfocus();

DateTime? pickedDate = await showDatePicker(
context: context,
initialDate: DateTime(2000),
firstDate: DateTime(1900),
lastDate: DateTime.now(),
builder: (context, child) {
return Theme(
data: ThemeData.dark().copyWith(
colorScheme: const ColorScheme.dark(
primary: Color(0xFF7B1E3A),
onPrimary: Color(0xFFF5E6CC),
surface: Color(0xFF1C1B1F),
onSurface: Color(0xFFF5E6CC),
),
),
child: child!,
);
},
);

if (pickedDate != null) {
dobController.text = dateFormat.format(pickedDate);
}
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
"Citizen Login",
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
"Verify Your Identity",
textAlign: TextAlign.center,
style: TextStyle(
color: Color(0xFFF5E6CC),
fontSize: 20,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 8),
const Text(
"Enter your details to continue",
textAlign: TextAlign.center,
style: TextStyle(color: Colors.white70),
),
const SizedBox(height: 30),

_buildTextField(
controller: voterIdController,
label: "Voter ID",
icon: Icons.credit_card,
),

const SizedBox(height: 20),

_buildTextField(
controller: dobController,
label: "Date of Birth",
icon: Icons.calendar_today,
keyboardType: TextInputType.number,
suffix: IconButton(
icon: const Icon(Icons.date_range,
color: Color(0xFFF5E6CC)),
onPressed: () => _pickDate(context),
),
formatters: [
FilteringTextInputFormatter.digitsOnly,
DobInputFormatter(),
],
),

const SizedBox(height: 30),

ElevatedButton(
onPressed: () => _login(context),
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF2E7D32),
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
TextInputType keyboardType = TextInputType.text,
Widget? suffix,
List<TextInputFormatter>? formatters,
}) {
return TextField(
controller: controller,
keyboardType: keyboardType,
inputFormatters: formatters,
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

// ===================== DOB FORMATTER =====================
class DobInputFormatter extends TextInputFormatter {
@override
TextEditingValue formatEditUpdate(
TextEditingValue oldValue,
TextEditingValue newValue,
) {
String digits = newValue.text.replaceAll('/', '');
if (digits.length > 8) digits = digits.substring(0, 8);

final buffer = StringBuffer();
for (int i = 0; i < digits.length; i++) {
buffer.write(digits[i]);
if (i == 1 || i == 3) buffer.write('/');
}

return TextEditingValue(
text: buffer.toString(),
selection: TextSelection.collapsed(offset: buffer.length),
);
}
}

