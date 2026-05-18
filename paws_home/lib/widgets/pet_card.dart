import 'package:flutter/material.dart';
import '../models/pet_model.dart';

class PetCard extends StatelessWidget {
  final Pet pet;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const PetCard({
    super.key,
    required this.pet,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

          children: [
            // TOP ACTIONS
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.end,

              children: [
                GestureDetector(
                  onTap: onTap,

                  child: const Icon(
                    Icons.edit_outlined,
                    size: 18,
                    color: Color(0xFF9C918C),
                  ),
                ),

                const SizedBox(width: 6),

                GestureDetector(
                  onTap: onDelete,

                  child: const Icon(
                    Icons.delete_outline,
                    size: 18,
                    color: Color(0xFFE57373),
                  ),
                ),
              ],
            ),

            // PET IMAGE
            CircleAvatar(
              radius: 32,
              backgroundColor:
                  const Color(0xFFF3E8E2),

              child: CircleAvatar(
                radius: 28,
                backgroundImage:
                    NetworkImage(pet.imageUrl),
              ),
            ),

            // NAME
            Text(
              pet.name,
              textAlign: TextAlign.center,

              maxLines: 1,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F1B1A),
              ),
            ),

            // BREED
            Text(
              pet.breed,
              textAlign: TextAlign.center,

              maxLines: 1,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF5F514C),
              ),
            ),

            // AGE BADGE
            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),

              decoration: BoxDecoration(
                color: const Color(0xFFEDE4FF),

                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Text(
                '${pet.age} yrs',

                style: const TextStyle(
                  color: Color(0xFF6A35FF),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}