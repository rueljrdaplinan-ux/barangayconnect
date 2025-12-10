import 'package:flutter/material.dart';
import 'request_page2.dart'; // <--- FIX 1: Sakto na ang filename

class RequestPage extends StatefulWidget {
  const RequestPage({super.key});

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  // --- 1. CONTROLLERS ---
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _contactController = TextEditingController();
  final _emailController = TextEditingController();

  // --- 2. CHECKBOX STATES ---
  bool isClearance = false;
  bool isBusinessPermit = false;
  bool isCedula = false;
  bool isResidency = false;
  bool isIndigency = false;
  bool isBarangayID = false;
  bool isOther = false;

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // --- 3. CHECKER ---
  bool get _hasStartedInput {
    bool hasCheck =
        isClearance ||
        isBusinessPermit ||
        isCedula ||
        isResidency ||
        isIndigency ||
        isBarangayID ||
        isOther;

    bool hasText =
        _nameController.text.isNotEmpty ||
        _addressController.text.isNotEmpty ||
        _contactController.text.isNotEmpty ||
        _emailController.text.isNotEmpty;

    return hasCheck || hasText;
  }

  // --- 4. VALIDATOR ---
  bool get _isFormComplete {
    bool hasCheck =
        isClearance ||
        isBusinessPermit ||
        isCedula ||
        isResidency ||
        isIndigency ||
        isBarangayID ||
        isOther;

    bool hasName = _nameController.text.trim().isNotEmpty;
    bool hasAddress = _addressController.text.trim().isNotEmpty;
    bool hasContact = _contactController.text.trim().isNotEmpty;
    bool hasEmail = _emailController.text.trim().isNotEmpty;

    return hasCheck && hasName && hasAddress && hasContact && hasEmail;
  }

  // --- 5. EXIT WARNING DIALOG ---
  Future<void> _showExitDialog() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Discard Changes?"),
          content: const Text("Going back will delete your progress."),
          actions: <Widget>[
            TextButton(
              child: const Text(
                "Keep Editing",
                style: TextStyle(color: Colors.black54),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text(
                "Discard",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Stack(
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/barangay_bg.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  height: 180,
                  width: double.infinity,
                  color: Colors.orange.withValues(alpha: 0.6),
                ),
                Positioned(
                  top: 50,
                  left: 10,
                  right: 10,
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                            size: 35,
                          ),
                          onPressed: () {
                            if (_hasStartedInput) {
                              _showExitDialog();
                            } else {
                              Navigator.pop(context);
                            }
                          },
                        ),
                      ),
                      const Text(
                        "Request Barangay\nDocument",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF3E2723),
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 25.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "SELECT DOCUMENT TYPE",
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 19),
                  ),
                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFCC80),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _buildCheckbox(
                                "Barangay Clearance",
                                isClearance,
                                (v) => setState(() => isClearance = v!),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildCheckbox(
                                "Business Permit",
                                isBusinessPermit,
                                (v) => setState(() => isBusinessPermit = v!),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _buildCheckbox(
                                "Cedula",
                                isCedula,
                                (v) => setState(() => isCedula = v!),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildCheckbox(
                                "Residency Certificate",
                                isResidency,
                                (v) => setState(() => isResidency = v!),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _buildCheckbox(
                                "Indigency",
                                isIndigency,
                                (v) => setState(() => isIndigency = v!),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildCheckbox(
                                "Barangay ID",
                                isBarangayID,
                                (v) => setState(() => isBarangayID = v!),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            SizedBox(
                              width: 35,
                              child: Transform.scale(
                                scale: 1.3,
                                child: Checkbox(
                                  value: isOther,
                                  activeColor: Colors.black,
                                  onChanged: (v) =>
                                      setState(() => isOther = v!),
                                ),
                              ),
                            ),
                            const Text(
                              "Other: ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3E2723),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 40,
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Colors.black,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    "REQUESTOR INFORMATION",
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 19),
                  ),
                  const SizedBox(height: 20),

                  _buildTextField(
                    "Full Name",
                    "Enter your full name",
                    _nameController,
                  ),
                  _buildTextField(
                    "Address",
                    "Complete address",
                    _addressController,
                  ),
                  _buildTextField(
                    "Contact Number",
                    "Active mobile number",
                    _contactController,
                  ),
                  _buildTextField(
                    "Email Address",
                    "Your email address",
                    _emailController,
                  ),

                  const SizedBox(height: 30),

                  Center(
                    child: SizedBox(
                      width: 180,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_isFormComplete) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RequestPage2(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Please select a document AND fill out all fields.",
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 5,
                        ),
                        child: const Text(
                          "Next",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- FIX 2: GIBALIK ANG HELPER WIDGETS ---

  Widget _buildCheckbox(String label, bool value, Function(bool?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 30,
            height: 30,
            child: Transform.scale(
              scale: 1.2,
              child: Checkbox(
                value: value,
                activeColor: Colors.black,
                checkColor: Colors.white,
                side: const BorderSide(color: Colors.black, width: 1.5),
                onChanged: onChanged,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3E2723),
                  height: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    String placeholder,
    TextEditingController controller,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            style: const TextStyle(fontSize: 16, color: Colors.black),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 18,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
