import 'package:flutter/material.dart';
// (Optionnel) importer l'écran suivant si tu l’as déjà créé
import 'create_password_screen.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Address"),
        centerTitle: true,
        backgroundColor: Colors.blue, // Tu peux personnaliser
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Street Address"),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: "e.g. 123 Rue du Marché",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              const Text("City"),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: "e.g. Dakar",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              const Text("Country"),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: "e.g. Sénégal",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Action quand on clique sur "Continue"
                    // 👉 Remplacer ci-dessous si tu as déjà l'écran suivant

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Adresse enregistrée"),
                      ),
                    );

                    // Exemple : aller à l'écran suivant
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (context) => const CreatePasswordScreen()),
                    // );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    backgroundColor: Colors.blue,
                  ),
                  child: const Text("Continue"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
