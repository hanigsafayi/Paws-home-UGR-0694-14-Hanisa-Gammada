import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/pet_provider.dart';
import '../widgets/pet_card.dart';
import 'add_pet_screen.dart';
import 'edit_pet_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<PetProvider>(
        context,
        listen: false,
      ).fetchPets();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<PetProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F1EE),

      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            const Color(0xFF9C5700),

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddPetScreen(),
            ),
          );
        },
      ),

      body: SafeArea(
        child: provider.isLoading
            ? const Center(
                child:
                    CircularProgressIndicator(),
              )
            : provider.errorMessage.isNotEmpty
                ? Center(
                    child: Text(
                      provider.errorMessage,
                    ),
                  )
                : Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        const SizedBox(height: 10),

                        // HEADER
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,

                          children: [
                            const Text(
                              'Paws Home',

                              style: TextStyle(
                                fontSize: 24,
                                fontWeight:
                                    FontWeight
                                        .bold,

                                color: Color(
                                  0xFF9C5700,
                                ),
                              ),
                            ),

                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.pets,
                                color: Color(
                                  0xFF9C5700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Manage Pets',

                          style: TextStyle(
                            fontSize: 26,
                            fontWeight:
                                FontWeight.w700,
                            color:
                                Color(0xFF2D1F1A),
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          "Monitor your shelter pets easily.",

                          style: TextStyle(
                            fontSize: 14,
                            color:
                                Color(0xFF5E4B46),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // GRID
                        Expanded(
                          child: LayoutBuilder(
                            builder: (
                              context,
                              constraints,
                            ) {
                              int crossAxisCount =
                                  2;

                              if (constraints
                                      .maxWidth >
                                  900) {
                                crossAxisCount =
                                    4;
                              } else if (constraints
                                      .maxWidth >
                                  600) {
                                crossAxisCount =
                                    3;
                              }

                              return GridView.builder(
                                physics:
                                    const BouncingScrollPhysics(),

                                padding:
                                    const EdgeInsets.only(
                                  bottom: 80,
                                ),

                                itemCount:
                                    provider
                                        .pets
                                        .length,

                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount:
                                      crossAxisCount,

                                  crossAxisSpacing:
                                      14,

                                  mainAxisSpacing:
                                      14,

                                  childAspectRatio:
                                      0.82,
                                ),

                                itemBuilder:
                                    (
                                      context,
                                      index,
                                    ) {
                                  final pet =
                                      provider
                                              .pets[
                                          index];

                                  return PetCard(
                                    pet: pet,

                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) =>
                                                  EditPetScreen(
                                            pet:
                                                pet,
                                          ),
                                        ),
                                      );
                                    },

                                    onDelete:
                                        () async {
                                      await provider
                                          .deletePet(
                                        pet.id,
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}