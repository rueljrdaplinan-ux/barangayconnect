import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// IMPORTANTE: I-adjust ni nga import base sa location sa imong status_page.dart
// Kung naa sa lib folder diretso: import '../../status_page.dart';
import '../../status_page.dart'; 

class RequestPageStep3 extends StatefulWidget {
  const RequestPageStep3({super.key});

  @override
  State<RequestPageStep3> createState() => _RequestPageStep3State();
}

class _RequestPageStep3State extends State<RequestPageStep3> {
  // Checkbox Variables
  bool isPayOnline = false;
  bool isPayCash = false;
  bool isPickup = false;
  bool isDelivery = false;

  // --- SAVE TO FIREBASE FUNCTION ---
  Future<void> submitRequest() async {
    // Validation
    if ((!isPayOnline && !isPayCash) || (!isPickup && !isDelivery)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select Payment and Release method.", style: TextStyle(fontSize: 16)),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Loading Indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator(color: Colors.orange)),
    );

    try {
      // Simulate Network Delay (Optional)
      await Future.delayed(const Duration(seconds: 2));

      // Save to Firestore
      await FirebaseFirestore.instance.collection('requests').add({
        'title': 'Barangay Clearance',
        'requestor': 'Juan Dela Cruz', // Hardcoded for now
        'status': 'Pending',
        'date': DateTime.now().toString().split(' ')[0],
        'timestamp': FieldValue.serverTimestamp(),
        'payment_method': isPayOnline ? 'Online (Gcash)' : 'Cash',
        'release_method': isDelivery ? 'Delivery' : 'Pickup',
      });

      if (mounted) {
        Navigator.pop(context); // Close Loading Dialog

        // --- SUCCESS POP-UP ---
        showDialog(
          context: context,
          barrierDismissible: false, // Dili ma-close kung i-tap sa gawas
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            title: const Column(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 70),
                SizedBox(height: 10),
                Text("Success!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              ],
            ),
            content: const Text(
              "Your request has been submitted successfully.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // BUTTON 1: CHECK STATUS
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close Dialog
                      // Navigate to Status Page
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const StatusPage()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.orange, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text("Check Status", style: TextStyle(fontSize: 16, color: Colors.orange, fontWeight: FontWeight.bold)),
                  ),
                  
                  const SizedBox(height: 10),

                  // BUTTON 2: BACK TO HOME
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text("Back to Home", style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context); // Close Loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
    }
  }

  // Helper Widgets (Summary Row & Checkbox) - Same as before
  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 140, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87))),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.black))),
        ],
      ),
    );
  }

  Widget _buildCheckbox(String title, bool value, Function(bool?) onChanged) {
    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      activeColor: Colors.orange,
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      value: value,
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- HEADER SECTION ---
          Stack(
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/barangay_hall.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                height: 180,
                width: double.infinity,
                color: Colors.orange.withValues(alpha: 0.85),
                child: SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10, top: 10),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.black87, size: 30),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                      const Text(
                        "Review & Submit",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3E2723),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // --- MAIN CONTENT ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("REQUEST SUMMARY", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 10),
                  
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.orange.shade300, width: 1.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.2),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildSummaryRow("Document Type:", "Barangay Clearance"),
                        const Divider(),
                        _buildSummaryRow("Requestor Name:", "Juan Dela Cruz"),
                        const Divider(),
                        _buildSummaryRow("Address:", "123 Main Street, Brgy. ABC"),
                        const Divider(),
                        _buildSummaryRow("Contact:", "09123456789"),
                        const Divider(),
                        _buildSummaryRow("Uploaded Files:", "2 files attached"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text("PAYMENT & RELEASE OPTIONS", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 10),
                  
                  const Text("Payment Method:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54)),
                  _buildCheckbox("Pay Online (GCash/Maya)", isPayOnline, (v) => setState(() { isPayOnline = v!; isPayCash = !v; })),
                  _buildCheckbox("Pay Cash upon Pickup", isPayCash, (v) => setState(() { isPayCash = v!; isPayOnline = !v; })),

                  const SizedBox(height: 15),

                  const Text("Release Method:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54)),
                  _buildCheckbox("Pickup at Barangay Hall", isPickup, (v) => setState(() { isPickup = v!; isDelivery = !v; })),
                  _buildCheckbox("Home Delivery (+₱50)", isDelivery, (v) => setState(() { isDelivery = v!; isPickup = !v; })),

                  const SizedBox(height: 40),

                  // --- SUBMIT BUTTON ---
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        elevation: 5,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: submitRequest,
                      child: const Text("Submit Request", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}