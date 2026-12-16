import 'package:flutter/material.dart';
import 'package:uiapp/models/checkout_validation.dart';

class DeliveryDetailsFields extends StatelessWidget {
  const DeliveryDetailsFields({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.addressController,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: nameController,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Recipient name',
            prefixIcon: Icon(Icons.person_outline),
            border: OutlineInputBorder(),
          ),
          validator: CheckoutValidation.recipientName,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Contact number',
            prefixIcon: Icon(Icons.phone_outlined),
            border: OutlineInputBorder(),
          ),
          validator: CheckoutValidation.phoneNumber,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: addressController,
          textCapitalization: TextCapitalization.sentences,
          minLines: 2,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Delivery address',
            hintText: 'Street, area, building or landmark',
            alignLabelWithHint: true,
            prefixIcon: Icon(Icons.location_on_outlined),
            border: OutlineInputBorder(),
          ),
          validator: CheckoutValidation.deliveryAddress,
        ),
      ],
    );
  }
}
