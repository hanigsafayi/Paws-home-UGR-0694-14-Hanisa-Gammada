import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pet_model.dart';
import '../providers/pet_provider.dart';

class EditPetScreen extends StatefulWidget {
  final Pet pet;

  const EditPetScreen({
    super.key,
    required this.pet,
  });

  @override
  State<EditPetScreen> createState() =>
      _EditPetScreenState();
}

class _EditPetScreenState
    extends State<EditPetScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController breedController;
  late TextEditingController ageController;
  late TextEditingController imageController;
  late TextEditingController
      descriptionController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.pet.name,
    );

    breedController = TextEditingController(
      text: widget.pet.breed,
    );

    ageController = TextEditingController(
      text: widget.pet.age.toString(),
    );

    imageController = TextEditingController(
      text: widget.pet.imageUrl,
    );

    descriptionController =
        TextEditingController(
      text: widget.pet.description,
    );
  }

  InputDecoration customInputDecoration(
    String hint,
  ) {
    return InputDecoration(
      hintText: hint,

      filled: true,
      fillColor: Colors.white,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),

      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),

        borderSide: BorderSide(
          color:
              Colors.orange.withOpacity(0.2),
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),

        borderSide: BorderSide(
          color:
              Colors.orange.withOpacity(0.2),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),

        borderSide: const BorderSide(
          color: Color(0xFFF28C38),
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF7F1EE),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,

        backgroundColor:
            const Color(0xFFF7F1EE),

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFFF28C38),
            size: 32,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Edit Pet',

          style: TextStyle(
            color: Color(0xFF7A1F00),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 10,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 10),

                // PET IMAGE
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 95,
                        backgroundColor:
                            Colors.white,

                        child: CircleAvatar(
                          radius: 88,
                          backgroundImage:
                              NetworkImage(
                            imageController.text,
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 10,
                        right: 0,

                        child: Container(
                          padding:
                              const EdgeInsets.all(
                            12,
                          ),

                          decoration:
                              const BoxDecoration(
                            color:
                                Color(0xFFF28C38),
                            shape:
                                BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                const Center(
                  child: Text(
                    'Update Profile Photo',

                    style: TextStyle(
                      color:
                          Color(0xFFC17650),
                      fontSize: 18,
                      fontWeight:
                          FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // PET NAME
                const Text(
                  'Pet Name',

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                    color: Color(0xFF7A1F00),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: nameController,
                  decoration:
                      customInputDecoration(
                    'Enter pet name',
                  ),
                ),

                const SizedBox(height: 26),

                // BREED
                const Text(
                  'Breed',

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                    color: Color(0xFF7A1F00),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: breedController,
                  decoration:
                      customInputDecoration(
                    'Enter breed',
                  ),
                ),

                const SizedBox(height: 26),

                // AGE
                const Text(
                  'Age',

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                    color: Color(0xFF7A1F00),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: ageController,
                  keyboardType:
                      TextInputType.number,

                  decoration:
                      customInputDecoration(
                    'Enter age',
                  ),
                ),

                const SizedBox(height: 26),

                // IMAGE URL
                const Text(
                  'Image URL',

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                    color: Color(0xFF7A1F00),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: imageController,

                  decoration:
                      customInputDecoration(
                    'Paste image URL',
                  ),

                  onChanged: (_) {
                    setState(() {});
                  },
                ),

                const SizedBox(height: 26),

                // DESCRIPTION
                const Text(
                  'Description',

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                    color: Color(0xFF7A1F00),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller:
                      descriptionController,

                  maxLines: 5,

                  decoration:
                      customInputDecoration(
                    'Tell us about your pet...',
                  ),
                ),

                const SizedBox(height: 40),

                // BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 65,

                  child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(
                        0xFFF28C38,
                      ),

                      elevation: 5,

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),
                      ),
                    ),

                    onPressed: isLoading
                        ? null
                        : () async {
                            setState(() {
                              isLoading = true;
                            });

                            final updatedPet =
                                Pet(
                              id:
                                  widget.pet.id,
                              name:
                                  nameController
                                      .text,
                              breed:
                                  breedController
                                      .text,
                              age: int.parse(
                                ageController
                                    .text,
                              ),
                              imageUrl:
                                  imageController
                                      .text,
                              description:
                                  descriptionController
                                      .text,
                            );

                            await Provider.of<
                                PetProvider>(
                              context,
                              listen: false,
                            ).updatePet(
                              updatedPet,
                            );

                            setState(() {
                              isLoading = false;
                            });

                            Navigator.pop(
                                context);
                          },

                    child: isLoading
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            'Update Pet',

                            style: TextStyle(
                              fontSize: 22,
                              fontWeight:
                                  FontWeight
                                      .bold,
                              color:
                                  Colors.white,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}