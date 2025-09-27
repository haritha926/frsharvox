import 'package:flutter/material.dart';

class NewContactPage extends StatefulWidget {
  const NewContactPage({super.key});

  @override
  State<NewContactPage> createState() => _NewContactPageState();
}

class _NewContactPageState extends State<NewContactPage> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String? _selectedCountryCode;

  final List<String> _countryCodes = [
    "+91 (India)",
    "+1 (USA)",
    "+44 (UK)",
    "+61 (Australia)",
    "+81 (Japan)",
    "+49 (Germany)",
    "+33 (France)",
  ];

  // Simulated storage
  List<Map<String, String>> savedContacts = [];

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void saveContact() {
    if (_firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _selectedCountryCode == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    // Save contact
    Map<String, String> newContact = {
      "firstName": _firstNameController.text,
      "lastName": _lastNameController.text,
      "countryCode": _selectedCountryCode!,
      "email": _emailController.text,
    };

    setState(() {
      savedContacts.add(newContact);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Contact saved successfully!")),
    );

    // Clear fields
    _firstNameController.clear();
    _lastNameController.clear();
    _emailController.clear();
    setState(() {
      _selectedCountryCode = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("New Contact", style: TextStyle(color: Colors.green)),
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.green),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // First Name
            TextField(
              controller: _firstNameController,
              style: const TextStyle(color: Colors.green),
              decoration: InputDecoration(
                labelText: "First Name",
                labelStyle: const TextStyle(color: Colors.green),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Last Name
            TextField(
              controller: _lastNameController,
              style: const TextStyle(color: Colors.green),
              decoration: InputDecoration(
                labelText: "Last Name",
                labelStyle: const TextStyle(color: Colors.green),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Country Code Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green),
                borderRadius: BorderRadius.circular(5),
              ),
              child: DropdownButton<String>(
                dropdownColor: Colors.black,
                value: _selectedCountryCode,
                isExpanded: true,
                hint: const Text("Select Country Code", style: TextStyle(color: Colors.green)),
                icon: const Icon(Icons.arrow_drop_down, color: Colors.green),
                underline: const SizedBox(),
                style: const TextStyle(color: Colors.green),
                onChanged: (value) {
                  setState(() {
                    _selectedCountryCode = value;
                  });
                },
                items: _countryCodes.map((code) {
                  return DropdownMenuItem(
                    value: code,
                    child: Text(code, style: const TextStyle(color: Colors.green)),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Email
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: Colors.green),
              decoration: InputDecoration(
                labelText: "Email ID",
                labelStyle: const TextStyle(color: Colors.green),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Scan QR Code Button
            ElevatedButton.icon(
              onPressed: () {
                // Add QR scan functionality here
              },
              icon: const Icon(Icons.qr_code_scanner, color: Colors.black),
              label: const Text("Scan QR Code", style: TextStyle(color: Colors.black)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            const SizedBox(height: 20),

            // Save Button
            ElevatedButton(
              onPressed: saveContact,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text("Save Contact", style: TextStyle(color: Colors.black)),
            ),

            const SizedBox(height: 30),

            // Display saved contacts (optional)
            if (savedContacts.isNotEmpty) ...[
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("Saved Contacts", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 10),
              Column(
                children: savedContacts.map((contact) {
                  return ListTile(
                    leading: const Icon(Icons.person, color: Colors.green),
                    title: Text("${contact['firstName']} ${contact['lastName']}", style: const TextStyle(color: Colors.green)),
                    subtitle: Text("${contact['countryCode']} | ${contact['email']}", style: const TextStyle(color: Colors.green)),
                  );
                }).toList(),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
