import 'package:flutter/material.dart';
import 'package:taskflow_api/models/user.dart';
import 'package:taskflow_api/widgets/detail_info_row.dart';

class UserDetailsScreen extends StatelessWidget {
  final User user;

  const UserDetailsScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.username),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: [
          _buildProfileHeader(context),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            title: 'Contact Information',
            children: [
              DetailInfoRow(icon: Icons.email_outlined, label: 'Email', value: user.email),
              DetailInfoRow(icon: Icons.phone_outlined, label: 'Phone', value: user.phone),
              DetailInfoRow(icon: Icons.public_outlined, label: 'Website', value: user.website),
            ],
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            title: 'Address',
            children: [
              DetailInfoRow(
                icon: Icons.location_city_outlined,
                label: 'Full Address',
                value: user.address.fullAddress,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            title: 'Company',
            children: [
              DetailInfoRow(icon: Icons.business_center_outlined, label: 'Name', value: user.company.name),
              DetailInfoRow(
                icon: Icons.format_quote_outlined,
                label: 'Catchphrase',
                value: user.company.catchPhrase,
              ),
              DetailInfoRow(icon: Icons.lightbulb_outline, label: 'Business', value: user.company.bs),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.2),
              child: Text(
                user.name.isNotEmpty ? user.name.substring(0, 1).toUpperCase() : '?',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
              ),
            ),
            const SizedBox(height: 16),
            Text(user.name, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text('@${user.username}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, {required String title, required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ...children,
        ],
      ),
    );
  }
}
