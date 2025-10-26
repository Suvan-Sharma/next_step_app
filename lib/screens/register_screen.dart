import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String? _age;
  String? _city;
  String? _state;
  String? _role;

  bool _initialized = false;

  final List<String> _ages = List.generate(33, (i) => (i + 18).toString());

  final List<String> _cities = [
    'New York, NY',
    'Los Angeles, CA',
    'Chicago, IL',
    'Houston, TX',
    'Phoenix, AZ',
    'Philadelphia, PA',
    'San Antonio, TX',
    'San Diego, CA',
    'Dallas, TX',
    'San Jose, CA',
    'Austin, TX',
    'Jacksonville, FL',
    'San Francisco, CA',
    'Columbus, OH',
    'Fort Worth, TX',
    'Indianapolis, IN',
    'Charlotte, NC',
    'Seattle, WA',
    'Denver, CO',
    'Washington, DC',
    'Boston, MA',
    'El Paso, TX',
    'Nashville, TN',
    'Detroit, MI',
    'Oklahoma City, OK',
    'Portland, OR',
    'Las Vegas, NV',
    'Memphis, TN',
    'Louisville, KY',
    'Baltimore, MD',
    'Milwaukee, WI',
    'Albuquerque, NM',
    'Tucson, AZ',
    'Fresno, CA',
    'Mesa, AZ',
    'Sacramento, CA',
    'Atlanta, GA',
    'Kansas City, MO',
    'Colorado Springs, CO',
    'Miami, FL',
    'Raleigh, NC',
    'Omaha, NE',
    'Long Beach, CA',
    'Virginia Beach, VA',
    'Oakland, CA',
    'Minneapolis, MN',
    'Tulsa, OK',
    'Arlington, TX',
    'Tampa, FL',
    'New Orleans, LA',
    'Honolulu, HI',
    'Anchorage, AK',
    'Other'
  ];

  final List<String> _states = [
    'Alabama (AL)',
    'Alaska (AK)',
    'Arizona (AZ)',
    'Arkansas (AR)',
    'California (CA)',
    'Colorado (CO)',
    'Connecticut (CT)',
    'Delaware (DE)',
    'District of Columbia (DC)',
    'Florida (FL)',
    'Georgia (GA)',
    'Hawaii (HI)',
    'Idaho (ID)',
    'Illinois (IL)',
    'Indiana (IN)',
    'Iowa (IA)',
    'Kansas (KS)',
    'Kentucky (KY)',
    'Louisiana (LA)',
    'Maine (ME)',
    'Maryland (MD)',
    'Massachusetts (MA)',
    'Michigan (MI)',
    'Minnesota (MN)',
    'Mississippi (MS)',
    'Missouri (MO)',
    'Montana (MT)',
    'Nebraska (NE)',
    'Nevada (NV)',
    'New Hampshire (NH)',
    'New Jersey (NJ)',
    'New Mexico (NM)',
    'New York (NY)',
    'North Carolina (NC)',
    'North Dakota (ND)',
    'Ohio (OH)',
    'Oklahoma (OK)',
    'Oregon (OR)',
    'Pennsylvania (PA)',
    'Rhode Island (RI)',
    'South Carolina (SC)',
    'South Dakota (SD)',
    'Tennessee (TN)',
    'Texas (TX)',
    'Utah (UT)',
    'Vermont (VT)',
    'Virginia (VA)',
    'Washington (WA)',
    'West Virginia (WV)',
    'Wisconsin (WI)',
    'Wyoming (WY)',
    'Other'
  ];
    
  final List<String> _roles = ['Student', 'Professional', 'Mentor', 'Other'];

  Future<void> _saveData() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', _nameController.text);
      await prefs.setString('age', _age ?? '');
      await prefs.setString('state', _state ?? '');
      await prefs.setString('city', _city ?? '');
      await prefs.setString('role', _role ?? '');
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    // Try to prefill from route arguments (passed after Google Sign-In)
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map) {
      final String? nameArg = args['name'] as String?;
      if (nameArg != null && nameArg.isNotEmpty) {
        _nameController.text = nameArg;
      }
    }

    // Also try to prefill any previously saved registration values
    SharedPreferences.getInstance().then((prefs) {
      final savedName = prefs.getString('name');
      final savedAge = prefs.getString('age');
      final savedState = prefs.getString('state');
      final savedCity = prefs.getString('city');
      final savedRole = prefs.getString('role');

      setState(() {
        if ((savedName ?? '').isNotEmpty) _nameController.text = savedName!;
        if ((savedAge ?? '').isNotEmpty) _age = savedAge!;
        if ((savedState ?? '').isNotEmpty) _state = savedState!;
        if ((savedCity ?? '').isNotEmpty) _city = savedCity!;
        if ((savedRole ?? '').isNotEmpty) _role = savedRole!;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  // Header Section
                  const Center(
                    child: Column(
                      children: [
                        Text(
                          "Tell us about yourself",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Help others get to know you better",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Form Fields with Card Design
                  _buildFormField(
                    child: TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        hintText: 'Enter your name',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      validator: (val) => val!.isEmpty ? 'Enter your name' : null,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildFormField(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Age',
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        hintText: 'Select your age',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                        suffixIcon: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xFFD2691E),
                        ),
                      ),
                      value: _age,
                      items: _ages
                          .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                          .toList(),
                      onChanged: (val) => setState(() => _age = val),
                      validator: (val) => val == null ? 'Select your age' : null,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildFormField(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'State',
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        hintText: 'Select your state',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                        suffixIcon: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xFFD2691E),
                        ),
                      ),
                      value: _state,
                      items: _states
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (val) => setState(() => _state = val),
                      validator: (val) => val == null ? 'Select your state' : null,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildFormField(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'City',
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        hintText: 'Select your city',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                        suffixIcon: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xFFD2691E),
                        ),
                      ),
                      value: _city,
                      items: _cities
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (val) => setState(() => _city = val),
                      validator: (val) => val == null ? 'Select your city' : null,
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildFormField(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Role',
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                        hintText: 'Select your role',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                        suffixIcon: Icon(
                          Icons.keyboard_arrow_down,
                          color: Color(0xFFD2691E),
                        ),
                      ),
                      value: _role,
                      items: _roles
                          .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                          .toList(),
                      onChanged: (val) => setState(() => _role = val),
                      validator: (val) => val == null ? 'Select your role' : null,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Continue Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveData,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        "Continue",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: child,
      ),
    );
  }
}
