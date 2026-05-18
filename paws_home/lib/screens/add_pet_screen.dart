import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pet_model.dart';
import '../providers/pet_provider.dart';

class AddPetScreen extends StatefulWidget {
  const AddPetScreen({super.key});

  @override
  State<AddPetScreen> createState() =>
      _AddPetScreenState();
}

class _AddPetScreenState
    extends State<AddPetScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController =
      TextEditingController();

  final breedController =
      TextEditingController();

  final ageController =
      TextEditingController();

  final imageController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  String selectedSize = 'Small';

  bool isLoading = false;

  InputDecoration customInputDecoration(
    String hint,
  ) {
    return InputDecoration(
      hintText: hint,

      filled: true,
      fillColor: Colors.white,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide: BorderSide(
          color:
              Colors.orange.withOpacity(0.2),
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

        borderSide: BorderSide(
          color:
              Colors.orange.withOpacity(0.2),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(16),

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
        backgroundColor:
            const Color(0xFFF7F1EE),

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF9C5700),
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: const Text(
          'Add Pet',

          style: TextStyle(
            color: Color(0xFF9C5700),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Padding(
                  padding:
                      const EdgeInsets.only(
                    top: 20,
                  ),

                  child: Center(
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 65,
                              backgroundColor:
                                  Colors.white,

                              child:
                                  CircleAvatar(
                                radius: 60,

                                backgroundColor:
                                    const Color(
                                  0xFFE8DED8,
                                ),

                                backgroundImage:
                                    imageController
                                            .text
                                            .isNotEmpty
                                        ? NetworkImage(
                                            imageController
                                                .text,
                                          )
                                        : null,

                                child:
                                    imageController
                                            .text
                                            .isEmpty
                                        ? const Icon(
                                            Icons
                                                .pets,
                                            size:
                                                55,
                                            color:
                                                Color(
                                              0xFF8C7266,
                                            ),
                                          )
                                        : null,
                              ),
                            ),

                            Positioned(
                              bottom: 0,
                              right: 0,

                              child:
                                  Container(
                                padding:
                                    const EdgeInsets.all(
                                  12,
                                ),

                                decoration:
                                    const BoxDecoration(
                                  color:
                                      Color(
                                    0xFFF28C38,
                                  ),

                                  shape: BoxShape
                                      .circle,
                                ),

                                child:
                                    const Icon(
                                  Icons
                                      .camera_alt,

                                  color: Colors
                                      .white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Padding(
                          padding:
                              const EdgeInsets.only(
                            top: 14,
                          ),

                          child: const Text(
                            'Add Profile Photo',

                            style:
                                TextStyle(
                              fontSize:
                                  18,

                              fontWeight:
                                  FontWeight
                                      .w600,

                              color:
                                  Color(
                                0xFF9C5700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding:
                      const EdgeInsets.only(
                    top: 40,
                    bottom: 10,
                  ),

                  child: const Text(
                    'Pet Name',

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Color(0xFF5C2C10),
                    ),
                  ),
                ),

                TextFormField(
                  controller: nameController,

                  decoration:
                      customInputDecoration(
                    'e.g. Buddy',
                  ),

                  validator: (value) {
                    if (value == null ||
                        value.isEmpty) {
                      return 'Required';
                    }

                    return null;
                  },
                ),

                Padding(
                  padding:
                      const EdgeInsets.only(
                    top: 22,
                    bottom: 10,
                  ),

                  child: const Text(
                    'Breed',

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Color(0xFF5C2C10),
                    ),
                  ),
                ),

                TextFormField(
                  controller:
                      breedController,

                  decoration:
                      customInputDecoration(
                    'e.g. Golden Retriever',
                  ),
                ),

                Padding(
                  padding:
                      const EdgeInsets.only(
                    top: 22,
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [
                            const Padding(
                              padding:
                                  EdgeInsets.only(
                                bottom:
                                    10,
                              ),

                              child: Text(
                                'Age',

                                style:
                                    TextStyle(
                                  fontSize:
                                      18,

                                  fontWeight:
                                      FontWeight
                                          .bold,

                                  color:
                                      Color(
                                    0xFF5C2C10,
                                  ),
                                ),
                              ),
                            ),

                            TextFormField(
                              controller:
                                  ageController,

                              keyboardType:
                                  TextInputType
                                      .number,

                              decoration:
                                  customInputDecoration(
                                'e.g. 2 years',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding:
                      const EdgeInsets.only(
                    top: 22,
                    bottom: 10,
                  ),

                  child: const Text(
                    'Image URL',

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Color(0xFF5C2C10),
                    ),
                  ),
                ),

                TextFormField(
                  controller:
                      imageController,

                  onChanged: (_) {
                    setState(() {});
                  },

                  decoration:
                      customInputDecoration(
                    'Paste link to pet photo',
                  ).copyWith(
                    prefixIcon:
                        const Icon(
                      Icons.link,
                      color:
                          Color(0xFFC8B3A7),
                    ),
                  ),
                ),

                Padding(
                  padding:
                      const EdgeInsets.only(
                    top: 22,
                    bottom: 10,
                  ),

                  child: const Text(
                    'Description',

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Color(0xFF5C2C10),
                    ),
                  ),
                ),

                TextFormField(
                  controller:
                      descriptionController,

                  maxLines: 5,

                  decoration:
                      customInputDecoration(
                    "Tell us about Buddy's personality, habits, and needs...",
                  ),
                ),

                Padding(
                  padding:
                      const EdgeInsets.only(
                    top: 40,
                    bottom: 30,
                  ),

                  child: SizedBox(
                    width: double.infinity,
                    height: 65,

                    child:
                        ElevatedButton(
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
                            40,
                          ),
                        ),
                      ),

                      onPressed:
                          isLoading
                              ? null
                              : () async {
                                  if (_formKey
                                      .currentState!
                                      .validate()) {
                                    setState(() {
                                      isLoading =
                                          true;
                                    });

                                    final pet =
                                        Pet(
                                      id: '',
                                      name:
                                          nameController
                                              .text,

                                      breed:
                                          breedController
                                              .text,

                                      age:
                                          int.parse(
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
                                      listen:
                                          false,
                                    ).addPet(
                                      pet,
                                    );

                                    setState(() {
                                      isLoading =
                                          false;
                                    });

                                    Navigator.pop(
                                      context,
                                    );
                                  }
                                },

                      child:
                          isLoading
                              ? const CircularProgressIndicator(
                                  color:
                                      Colors.white,
                                )
                              : Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment
                                          .center,

                                  children: [
                                    const Icon(
                                      Icons
                                          .add_circle_outline,

                                      color:
                                          Colors
                                              .white,
                                    ),

                                    Padding(
                                      padding:
                                          const EdgeInsets.only(
                                        left:
                                            10,
                                      ),

                                      child:
                                          const Text(
                                        'Add Pet',

                                        style:
                                            TextStyle(
                                          fontSize:
                                              22,

                                          fontWeight:
                                              FontWeight.bold,

                                          color:
                                              Colors.white,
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
          ),
        ),
      ),
    );
  }
}