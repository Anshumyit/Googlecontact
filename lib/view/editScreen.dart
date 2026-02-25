import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/contact_provider.dart';
import '../models/contact_model.dart';
import '../utlis/custom.dart';
import '../utlis/dialogbox.dart';
import 'package:flutter/services.dart';

class EditScreen extends StatefulWidget {
  final Contact contact;
  const EditScreen({super.key, required this.contact});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  final _form = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController companyController;
  late TextEditingController jobTitleController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.contact.name);
    phoneController = TextEditingController(text: widget.contact.phone);
    emailController = TextEditingController(text: widget.contact.email);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ContactProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Contact")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.person),
                  labelText: "Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Name is required";
                  }
                  return null;
                },
              ),
              UtiliyWidget.verticalSpace(10),
              TextFormField(
                controller: phoneController,
                decoration:  InputDecoration(
                  prefixIcon: const Icon(Icons.phone),
                  labelText: "Phone",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Phone number is required";
                  }
                  if (value.length != 10) {
                    return "Phone must be 10 digits";
                  }
                  return null;
                },
              ),
              UtiliyWidget.verticalSpace(10),
              TextFormField(
                controller: emailController,
                decoration:  InputDecoration(
                  prefixIcon: const Icon(Icons.email),
                  labelText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  }
                  if (!RegExp(
                    r'^[a-zA-Z0-9._%+-]+@gmail\.com$',
                  ).hasMatch(value)) {
                    return "Enter a valid Gmail address";
                  }
                  return null;
                },
              ),
              UtiliyWidget.verticalSpace(10),

              ElevatedButton(
                onPressed: () async {
                  if (_form.currentState!.validate()) {
                    final updatedContact = Contact(
                      id: widget.contact.id,
                      name: nameController.text.trim(),
                      phone: phoneController.text.trim(),
                      email: emailController.text.trim(),
                      isFavorite: widget.contact.isFavorite,
                    );

                    await provider.updateContact(updatedContact);

                    showDialog(
                      context: context,
                      builder: (context) => SuccessDialog(
                        message: "Contact updated successfully!",
                        Ok: () {
                          Navigator.pop(context);
                        },
                      ),
                    );
                  }
                },
                child: const Text("Update"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
