// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Burgermenu extends StatelessWidget {
//   const Burgermenu({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return Drawer(
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           topRight: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//       ),
//       backgroundColor: colorScheme.surface,
//       child: SafeArea(
//         child: Column(
//           children: [
//               Padding(
//     padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
//     child: ListTile(
//       contentPadding: EdgeInsets.zero,
//       leading: const CircleAvatar(
//         radius: 30,
//         backgroundImage: AssetImage('lib/assets/images/logo.png'),
//       ),
//       title: Text(
//         'Welcome, User!',
//         style: Theme.of(context).textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//       ),
//       subtitle: Text(
//         'Explore your dashboard',
//         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//               color: colorScheme.onSurfaceVariant,
//             ),
//       ),
//     ),
// ),


//             const Divider(),

//             // Menu Buttons
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _buildTile(context, Icons.shopping_bag_outlined, 'Orders'),
//                     _buildTile(context, Icons.info_outline, 'About Us'),
//                     _buildTile(context, Icons.article_outlined, 'Stories'),
//                     _buildTile(context, Icons.handshake_outlined, 'Artisans'),
//                     _buildTile(context, Icons.contact_page, 'Contact'),
//                   ],
//                 ),
//               ),
//             ),

//             // Logout Button Fixed at Bottom
//             Padding(
//               padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
//               child: _logoutTile(context),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTile(BuildContext context, IconData icon, String title) {
//     final colorScheme = Theme.of(context).colorScheme;

//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton.icon(
//         onPressed: () => Navigator.pop(context),
//         icon: Icon(icon, color: colorScheme.onPrimary),
//         label: Text(
//           title,
//           style: TextStyle(
//             color: colorScheme.onPrimary,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: colorScheme.primary,
//           foregroundColor: colorScheme.onPrimary,
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         ),
//       ),
//     );
//   }

//   Widget _logoutTile(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       child: FilledButton.icon(
//         icon: const Icon(Icons.logout),
//         label: const Text(
//           'Logout',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         style: FilledButton.styleFrom(
//           backgroundColor: Colors.red.shade700,
//           foregroundColor: Colors.white,
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         ),
//         onPressed: () async {
//           final prefs = await SharedPreferences.getInstance();
//           await prefs.remove('token');
//           if (context.mounted) {
//             Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
//           }
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Burgermenu extends StatelessWidget {
  const Burgermenu({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      backgroundColor: colorScheme.surface,
      child: SafeArea(
        child: Column(
          children: [
            // Profile Section
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('lib/assets/images/logo.png'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sandra Adams',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                              ),
                        ),
                        Text(
                          'sandra_a88@gmail.com',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_drop_down, color: colorScheme.onSurface),
                ],
              ),
            ),

            const Divider(height: 1),

            // Menu Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(context, Icons.folder, 'My Files', selected: true),
                  _buildDrawerItem(context, Icons.people_outline, 'Shared with me'),
                  _buildDrawerItem(context, Icons.star_border, 'Starred'),
                  _buildDrawerItem(context, Icons.access_time, 'Recent'),
                  _buildDrawerItem(context, Icons.check_circle_outline, 'Offline'),
                  _buildDrawerItem(context, Icons.upload_file, 'Uploads'),
                  _buildDrawerItem(context, Icons.cloud_upload_outlined, 'Backups'),
                  _buildDrawerItem(context, Icons.delete_outline, 'Trash'),
                ],
              ),
            ),

            const Divider(),

            // Logout Tile (bottom fixed)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: _logoutTile(context, colorScheme),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, {bool selected = false}) {
    final colorScheme = Theme.of(context).colorScheme;

    final color = selected ? colorScheme.primary : colorScheme.onSurface;
    final tileColor = selected ? colorScheme.primaryContainer : Colors.transparent;

    return Material(
      color: tileColor,
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: TextStyle( 
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            color: color,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }

  Widget _logoutTile(BuildContext context, ColorScheme colorScheme) {
    return ListTile(
      leading: Icon(Icons.settings, color: colorScheme.onSurface),
      title: Text(
        'Log out',
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: colorScheme.onSurface,
        ),
      ),
      onTap: () async {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove('token');
        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
        }
      },
    );
  }
}
