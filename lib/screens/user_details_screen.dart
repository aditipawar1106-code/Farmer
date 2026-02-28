import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UserDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> userData;
  const UserDetailsScreen({super.key, required this.userData});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  static const Color primaryGreen = Color(0xFF1B5E20);

  final _formKey = GlobalKey<FormState>();

  late TextEditingController fname;
  late TextEditingController mname;
  late TextEditingController lname;
  late TextEditingController mobile;
  late TextEditingController address;
  late TextEditingController pincode;
  String? gender;
  DateTime? dob;
  String? role;

  @override
  void initState() {
    super.initState();
    final user = widget.userData;
    fname = TextEditingController(text: user['fname']);
    mname = TextEditingController(text: user['mname'] ?? '');
    lname = TextEditingController(text: user['lname']);
    mobile = TextEditingController(text: user['mobile']);
    address = TextEditingController(text: user['address']);
    pincode = TextEditingController(text: user['pincode']);
    gender = user['gender'];
    dob = user['dob'];
    role = user['role'];
  }

  InputDecoration box(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: primaryGreen),
      border: const OutlineInputBorder(),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: primaryGreen, width: 2),
      ),
    );
  }

  Future pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: dob ?? DateTime.now(),
    );
    if (date != null) {
      setState(() {
        dob = date;
      });
    }
  }

  void showSuccessPopup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 40,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Details Updated Successfully",
              style: TextStyle(fontSize: 16),
            )
          ],
        ),
      ),
    );
  }

  void updateDetails() {
    if (_formKey.currentState!.validate()) {
      widget.userData['fname'] = fname.text;
      widget.userData['mname'] = mname.text;
      widget.userData['lname'] = lname.text;
      widget.userData['mobile'] = mobile.text;
      widget.userData['address'] = address.text;
      widget.userData['pincode'] = pincode.text;
      widget.userData['gender'] = gender;
      widget.userData['dob'] = dob;
      widget.userData['role'] = role;

      showSuccessPopup();
    }
  }

  /// Header with back button (rectangular, same height as dashboard)
  Widget headerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 15),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 15),
          const Text(
            "User Details",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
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
          headerCard(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField(
                      decoration: box("Role"),
                      value: role,
                      items: ["Farmer", "Supplier"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => role = v.toString(),
                      validator: (v) => v == null ? "Select Role" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: fname,
                      decoration: box("First Name"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: mname,
                      decoration: box("Middle Name"),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: lname,
                      decoration: box("Last Name"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField(
                      decoration: box("Gender"),
                      value: gender,
                      items: ["Male", "Female", "Other"]
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => gender = v.toString(),
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: pickDate,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_today, color: primaryGreen),
                            const SizedBox(width: 10),
                            Text(dob == null
                                ? "Select DOB"
                                : DateFormat("dd-MM-yyyy").format(dob!)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: mobile,
                      keyboardType: TextInputType.phone,
                      decoration: box("Mobile Number"),
                      validator: (v) =>
                      v == null || v.length != 10 ? "Enter 10 digit mobile" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: address,
                      maxLines: 3,
                      decoration: box("Address"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: pincode,
                      keyboardType: TextInputType.number,
                      decoration: box("Pincode"),
                      validator: (v) =>
                      v!.length != 6 ? "Enter 6 digit pincode" : null,
                    ),
                    const SizedBox(height: 30),
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF57C00), Color(0xFFFFB74D)],
                        ),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                        ),
                        onPressed: updateDetails,
                        child: const Text(
                          "Update Details",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}