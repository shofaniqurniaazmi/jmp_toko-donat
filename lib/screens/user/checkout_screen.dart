import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../user/invoice.dart';

class CheckoutScreen extends StatefulWidget {
  final double total;
  final int itemCount;

  const CheckoutScreen({
    super.key,
    required this.total,
    required this.itemCount,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  bool _isGettingLocation = false;

  Future<void> _getCurrentLocation() async {
    setState(() {
      _isGettingLocation = true;
    });

    bool serviceEnabled;
    LocationPermission permission;

    // Cek apakah GPS aktif
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _isGettingLocation = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aktifkan layanan lokasi terlebih dahulu.')),
      );
      return;
    }

    // Cek izin lokasi
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _isGettingLocation = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Izin lokasi ditolak.')),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => _isGettingLocation = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Izin lokasi ditolak permanen.')),
      );
      return;
    }

    // Ambil lokasi saat ini
    final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    setState(() {
      _isGettingLocation = false;
      _addressController.text =
      'Lat: ${position.latitude}, Long: ${position.longitude}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final isTablet = media.width > 600;
    final fontSize = isTablet ? 18.0 : media.width * 0.045;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFB6C1),
        title: const Text('Checkout'),
        centerTitle: true,
      ),
      backgroundColor: Colors.pink[50],
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: media.width * 0.07,
          vertical: media.height * 0.03,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text(
                'Total ${widget.itemCount} item: \$${widget.total.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: fontSize * 1.1,
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
              ),
              SizedBox(height: media.height * 0.03),
              _buildTextField(_nameController, 'Nama Lengkap', fontSize),
              SizedBox(height: media.height * 0.02),
              _buildTextField(_emailController, 'Email', fontSize,
                  keyboardType: TextInputType.emailAddress),
              SizedBox(height: media.height * 0.02),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      _addressController,
                      'Alamat (otomatis dari GPS)',
                      fontSize,
                      maxLines: 2,
                    ),
                  ),
                  IconButton(
                    icon: _isGettingLocation
                        ? const CircularProgressIndicator(color: Colors.pinkAccent)
                        : const Icon(Icons.location_on, color: Colors.pinkAccent),
                    onPressed: _isGettingLocation ? null : _getCurrentLocation,
                  ),
                ],
              ),
              SizedBox(height: media.height * 0.02),
              _buildTextField(
                _noteController,
                'Catatan untuk penjual (opsional)',
                fontSize,
                maxLines: 3,
              ),
              SizedBox(height: media.height * 0.05),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  padding: EdgeInsets.symmetric(
                    horizontal: media.width * 0.3,
                    vertical: media.height * 0.02,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => InvoiceScreen(
                          name: _nameController.text,
                          email: _emailController.text,
                          address: _addressController.text,
                          note: _noteController.text,
                          total: widget.total,
                          itemCount: widget.itemCount,
                        ),
                      ),
                    );
                  }
                },

                child: Text(
                  'Kirim Pesanan',
                  style: TextStyle(
                    fontSize: fontSize,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      double fontSize,
      {TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.isEmpty) return 'Wajib diisi';
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.pinkAccent),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
