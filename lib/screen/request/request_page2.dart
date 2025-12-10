import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'request_page3.dart'; // <--- SIGUROA NGA SAKTO ANG IMPORT

class RequestPage2 extends StatefulWidget {
  const RequestPage2({super.key});

  @override
  State<RequestPage2> createState() => _RequestPage2State();
}

class _RequestPage2State extends State<RequestPage2> {
  // Listahan sa mga na-upload nga files
  List<PlatformFile> uploadedFiles = [];

  // Function para mag-pick og file (Images & Documents)
  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true, 
      type: FileType.custom,
      // Gitugotan nato ang JPG, PNG, PDF, ug DOC files
      allowedExtensions: ['jpg', 'png', 'pdf', 'doc', 'docx'],
    );

    if (result != null) {
      setState(() {
        uploadedFiles.addAll(result.files);
      });
    }
  }

  // Function para tangtangon ang file kung nasayop og upload
  void removeFile(PlatformFile file) {
    setState(() {
      uploadedFiles.remove(file);
    });
  }

  // Helper widget para sa Bullet Points
  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14, color: Colors.black87))),
        ],
      ),
    );
  }

  // Helper widget para sa File Item (Display sa na-upload)
  Widget _buildFileItem(PlatformFile file) {
    String ext = file.extension?.toLowerCase() ?? "";
    IconData icon;
    Color iconColor;

    // Determine icon based on file type
    if (['jpg', 'png', 'jpeg'].contains(ext)) {
      icon = Icons.image;
      iconColor = Colors.orange;
    } else if (ext == 'pdf') {
      icon = Icons.picture_as_pdf;
      iconColor = Colors.red;
    } else {
      icon = Icons.insert_drive_file;
      iconColor = Colors.blue;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "${(file.size / 1024).toStringAsFixed(1)} KB", // File size
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          // Delete Button (X)
          IconButton(
            icon: const Icon(Icons.close, color: Colors.grey, size: 20),
            onPressed: () => removeFile(file),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- HEADER SECTION (IMAGE + ORANGE OVERLAY) ---
          Stack(
            children: [
              // 1. Background Image
              Container(
                height: 200, 
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    // Siguroa nga naa ni sa imong assets folder
                    image: AssetImage('assets/barangay_hall.png'), 
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // 2. Orange Overlay
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.orange.withValues(alpha: 0.85), 
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10, top: 10),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.black87, size: 28),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Request Barangay\nDocument",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3E2723), 
                          height: 1.2,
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
                  const Text("UPLOAD REQUIREMENTS", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Selected Document:", style: TextStyle(fontSize: 12, color: Colors.black54)),
                        SizedBox(height: 4),
                        Text("Barangay Clearance", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text("Required Documents:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  _buildBulletPoint("Valid ID (Photocopy or clear photo)"),
                  _buildBulletPoint("Proof of Residency (e.g., utility bill)"),
                  
                  const SizedBox(height: 20),
                  const Text("Upload your files:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  _buildBulletPoint("Maximum file size: 5MB per file"),
                  _buildBulletPoint("Accepted formats: JPG, PNG, PDF"),

                  const SizedBox(height: 30),

                  // Upload Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: OutlinedButton.icon(
                      onPressed: pickFile,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: Colors.orange, width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      icon: const Icon(Icons.cloud_upload, color: Colors.orange),
                      label: const Text("Tap to Upload Files", style: TextStyle(color: Colors.orange, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text("Uploaded Files:", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  
                  if (uploadedFiles.isEmpty)
                     Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                      ),
                      child: const Column(
                        children: [
                          Icon(Icons.folder_open, color: Colors.grey, size: 40),
                          SizedBox(height: 10),
                          Text("No files uploaded yet.", style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
                          Text("Please upload required documents.", style: TextStyle(color: Colors.redAccent, fontSize: 12)),
                        ],
                      ),
                     )
                  else
                    ...uploadedFiles.map((file) => _buildFileItem(file)),

                  const SizedBox(height: 40),

                  // --- BOTTOM BUTTONS ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Previous Button
                      SizedBox(
                        width: 140,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey, 
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: const Text("Previous", style: TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                      ),

                      const SizedBox(width: 20),

                      // Next Button (WITH VALIDATION)
                      SizedBox(
                        width: 140,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            // --- VALIDATION LOGIC ---
                            if (uploadedFiles.isEmpty) {
                              // Show Error if no files
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("⚠️ Please upload documents first!"),
                                  backgroundColor: Colors.red,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            } else {
                              // Proceed to Next Page if files exist
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const RequestPageStep3()),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: uploadedFiles.isEmpty ? Colors.orange.shade300 : Colors.orange, // Dim color if empty
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: const Text("Next", style: TextStyle(color: Colors.white, fontSize: 16)),
                        ),
                      ),
                    ],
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