
import 'package:flutter/material.dart';
import '../models/random_user.dart';

class ProfileScreen extends StatelessWidget {
  final RandomUser user;

  const ProfileScreen({
    super.key,
    required this.user,
  });

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Divider(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: Text(
              'GENERATED SAMPLE PROFILE',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Center(
            child: ClipOval(
              child: Image.network(
                user.picture,
                width: 140,
                height: 140,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;

                  return const SizedBox(
                    width: 140,
                    height: 140,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Colors.green,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    width: 140,
                    height: 140,
                    child: Icon(
                      Icons.person,
                      size: 90,
                      color: Colors.green,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 15),

          Center(
            child: Text(
              user.fullName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'PERSONAL INFORMATION',
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          detailRow('Gender', user.gender),
          detailRow('Date of Birth', user.dateOfBirth),
          detailRow('Age', user.age),
          detailRow('Nationality', user.nationality),

          const SizedBox(height: 15),

          const Text(
            'LOCATION DETAILS',
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          detailRow('Street', user.street),
          detailRow('City', user.city),
          detailRow('State', user.state),
          detailRow('Country', user.country),
          detailRow('Postcode', user.postcode),
          detailRow('Timezone', user.timezone),

          const SizedBox(height: 15),

          const Text(
            'CONTACT INFORMATION',
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          detailRow('Email', user.email),
          detailRow('Phone', user.phone),
          detailRow('Cellphone', user.cell),

          const SizedBox(height: 15),

          const Text(
            'REGISTRATION INFORMATION',
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          detailRow('Registration Date', user.registrationDate),
          detailRow('Registered Age', user.registrationAge),
          detailRow('ID Name', user.idName),
          detailRow('ID Value', user.idValue),

          const SizedBox(height: 15),

          const Text(
            'ACCOUNT IDENTIFIERS',
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          detailRow('Username', user.username),
          detailRow('UUID', user.uuid),

          const SizedBox(height: 20),

          const Text(
            'Note: This profile contains randomly generated sample data for educational purposes only.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
