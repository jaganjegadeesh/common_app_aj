// ignore_for_file: use_build_context_synchronously

import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:random_string/random_string.dart';
import '/theme/theme.dart';
import '/views/views.dart';
import '/models/models.dart';
import '/services/services.dart';
import '/utils/utils.dart';
import '/constants/constants.dart';

class CompanyRegister extends StatefulWidget {
  const CompanyRegister({super.key});

  @override
  State<CompanyRegister> createState() => _CompanyRegisterState();
}

class _CompanyRegisterState extends State<CompanyRegister> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _aboutController = TextEditingController();


  File? _selectedProfileImage;


  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late Future _future;


  @override
  void initState() {
    _future = _init();
    super.initState();
  }

  Future<void> _init() async {
    try {

      setState(() {});
    } catch (e) {
      FlushBar.show(context, e.toString(), isSuccess: false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileNumberController.dispose();
    _addressController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(16),
        bottomLeft: Radius.circular(16),
      ),
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        body: FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const WaitingLoading();
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: const TextStyle(color: AppColors.danger),
                ),
              );
            }

            return SingleChildScrollView(
              child: Center(
                child: Form(
                  key: _formKey,
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(
                                Icons.close,
                                color: AppColors.black,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Create Company",
                              style: Theme.of(context).textTheme.titleLarge!
                                  .copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildSectionCard(
                        title: "Company Details",
                        child: LayoutBuilder(
                          builder: (context, constraints) =>
                              _buildFormFields(constraints, 3),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildSectionCard(
                        title: "Contact Information",
                        child: LayoutBuilder(
                          builder: (context, constraints) =>
                              _buildContactFormFields(constraints, 2),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      _buildSectionCard(
                        title: "Profile Photo",
                        child: Center(child: _buildProfileUploader()),
                      ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              ElevatedButton.icon(
                onPressed: _submitForm,
                icon: const Icon(Icons.add, size: 18),
                label: const Text(
                  "Create",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({required String title, required Widget child}) {
    return Card(
      elevation: 0,
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Divider(color: Colors.grey.shade300),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildProfileUploader() {
    if (_selectedProfileImage != null) {
      return Stack(
        alignment: Alignment.topRight,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.file(
              _selectedProfileImage!,
              height: 140,
              width: 140,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: () async {
                File? result;
                if (kIsMobile) {
                  result = await PickImage.selectImage(context);
                } else {
                  result = await FilePick.pickFile(
                    context,
                    allowedExtensions: ['jpg', 'jpeg', 'png'],
                  );
                }

                if (result != null) {
                  _selectedProfileImage = result;
                  setState(() {});
                }
              },
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.danger,
                ),
                padding: const EdgeInsets.all(4),
                child: const Icon(
                  Icons.close,
                  size: 16,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      );
    }

    return GestureDetector(
      onTap: () async {
        var result = await FilePick.pickFile(
          context,
          allowedExtensions: ['jpg', 'jpeg', 'png'],
        );
        if (result != null) {
          setState(() => _selectedProfileImage = result);
        }
      },
      child: DottedBorder(
        options: RectDottedBorderOptions(),

        child: Container(
          height: 140,
          width: 140,
          decoration: const BoxDecoration(
            color: AppColors.grey200,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Iconsax.gallery, color: AppColors.grey700),
                SizedBox(height: 8),
                Text(
                  "Upload Photo",
                  style: TextStyle(color: AppColors.grey700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormFields(BoxConstraints constraints, int gridCounts) {
    final double currentWidth = constraints.maxWidth;
    const double horizontalSpacing = 16.0;
    const double verticalSpacing = 8.0;

    const double minColumnWidth = 220.0;

    final bool canShowGrid =
        currentWidth >=
        (minColumnWidth * gridCounts + horizontalSpacing * (gridCounts - 1));

    final double itemWidth = canShowGrid
        ? (currentWidth - horizontalSpacing * (gridCounts - 1)) / gridCounts
        : currentWidth;

    return Wrap(
      spacing: horizontalSpacing,
      runSpacing: verticalSpacing,
      children: [
        SizedBox(
          width: itemWidth,
          child: FormFields(
            label: 'Company Name',
            controller: _nameController,
            hintText: 'Enter Company Name',
            isRequired: true,
            valid: (input) => input == null || input.isEmpty
                ? 'Company Name is required'
                : null,
          ),
        ),
        SizedBox(
          width: itemWidth,
          child: FormFields(
            label: 'Mobile Number',
            controller: _mobileNumberController,
            hintText: 'Enter Mobile Number',
          ),
        ),
      ],
    );
  }

  Widget _buildContactFormFields(BoxConstraints constraints, int gridCounts) {
    final double currentWidth = constraints.maxWidth;
    const double horizontalSpacing = 16.0;
    const double verticalSpacing = 8.0;

    const double minColumnWidth = 220.0;

    final bool canShowGrid =
        currentWidth >=
        (minColumnWidth * gridCounts + horizontalSpacing * (gridCounts - 1));

    final double itemWidth = canShowGrid
        ? (currentWidth - horizontalSpacing * (gridCounts - 1)) / gridCounts
        : currentWidth;

    return Wrap(
      spacing: horizontalSpacing,
      runSpacing: verticalSpacing,
      children: [
        SizedBox(
          width: itemWidth,
          child: FormFields(
            label: 'Address',
            controller: _addressController,
            hintText: 'Enter Address',
            maxLines: 3,
          ),
        ),
        SizedBox(
          width: itemWidth,
          child: FormFields(
            label: 'About',
            controller: _addressController,
            hintText: 'Enter About',
            maxLines: 3,
          ),
        ),
      ],
    );
  }

void _submitForm() async {
  if (_formKey.currentState!.validate()) {
    try {
      futureLoading(context); // Show loading dialog/spinner

      final idLower = randomAlphaNumeric(10);
      FirebaseFirestore firebase = FirebaseFirestore.instance;

      // Check if company already exists
      var companyExists = await firebase
          .collection(Collections.company.name)
          .get();

      if (companyExists.docs.isNotEmpty) {
        Navigator.pop(context);
        FlushBar.show(context, 'Company already exists', isSuccess: false);
        return;
      }

      String? profileImageUrl;

      // ✅ Upload image to Firebase Storage
      if (_selectedProfileImage != null) {
        final storageRef = FirebaseStorage.instance
            .ref()
            .child('company_profiles')
            .child('$idLower.jpg');

        final uploadTask = storageRef.putFile(_selectedProfileImage!);
        final snapshot = await uploadTask.whenComplete(() => null);
        profileImageUrl = await snapshot.ref.getDownloadURL();
      }

      // ✅ Create company model
      final company = CompanyModel(
        companyId: idLower,
        name: _nameController.text.trim(),
        mobileNumber: _mobileNumberController.text.trim(),
        address: _addressController.text.trim(),
        about: _aboutController.text.trim(),
        profileImageUrl: profileImageUrl,
      );

      // ✅ Save to Firestore via your service
      var cid = await CompanyService.createCompany(company: company);
      Spdb.setCid(cid: cid);
      
      Navigator.pop(context); // Close loading
      Navigate.route(context, const Register());
      FlushBar.show(context, 'Company created successfully', isSuccess: true);

    } catch (e) {
      Navigator.pop(context);
      FlushBar.show(context, e.toString(), isSuccess: false);
    }
  }
}

}
