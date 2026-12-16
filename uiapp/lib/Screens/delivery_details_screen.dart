import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Components/delivery_details_fields.dart';
import 'package:uiapp/models/app_settings.dart';

class DeliveryDetailsScreen extends StatefulWidget {
  const DeliveryDetailsScreen({super.key});

  @override
  State<DeliveryDetailsScreen> createState() => _DeliveryDetailsScreenState();
}

class _DeliveryDetailsScreenState extends State<DeliveryDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    final settings = context.read<AppSettings>();
    _nameController = TextEditingController(text: settings.recipientName);
    _phoneController = TextEditingController(text: settings.phoneNumber);
    _addressController = TextEditingController(text: settings.deliveryAddress);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final settings = context.read<AppSettings>();
    settings.saveDeliveryDetails(
      recipientName: _nameController.text,
      phoneNumber: _phoneController.text,
      deliveryAddress: _addressController.text,
      deliveryCity: settings.deliveryCity,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Delivery details saved for this session.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Delivery details')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(22),
            children: [
              Text(
                'Where should we bring it?',
                style: GoogleFonts.dmSerifDisplay(fontSize: 28),
              ),
              const SizedBox(height: 7),
              Text(
                'Saved only in this app session; you can confirm or change it at checkout.',
                style: TextStyle(color: colors.onSurfaceVariant, height: 1.4),
              ),
              const SizedBox(height: 24),
              DeliveryDetailsFields(
                nameController: _nameController,
                phoneController: _phoneController,
                addressController: _addressController,
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: _save,
                  child: const Text('Save delivery details'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
