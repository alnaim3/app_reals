import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controller/AuthController.dart';
import '../Controller/LanguageController.dart';
import '../Controller/ThemeController.dart';

class Setting extends StatelessWidget {
  Setting({super.key});

  final LanguageController langController = Get.put(LanguageController());
  final ThemeController themeController = Get.find();
  final AuthController authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          /// ===== PROFILE CARD =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 32),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Mohamed Mostafa",
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "View Profile",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 24),

          /// ===== GENERAL =====
          _sectionTitle(context, "General"),

          _settingsTile(
            context,
            icon: Icons.dark_mode_outlined,
            title: 'dark_mode'.tr,
            trailing: Obx(
                  () => Switch(
                value: themeController.isDark.value,
                onChanged: (_) => themeController.toggleTheme(),
              ),
            ),
          ),

          _settingsTile(
            context,
            icon: Icons.language_outlined,
            title: 'language'.tr,
            trailing: DropdownButton<String>(
              underline: const SizedBox(),
              value: Get.locale?.languageCode,
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'ar', child: Text('العربية')),
              ],
              onChanged: (value) {
                if (value == 'ar') {
                  langController.changeLanguage('ar', 'SA');
                } else {
                  langController.changeLanguage('en', 'US');
                }
              },
            ),
          ),

          const SizedBox(height: 24),

          /// ===== ACCOUNT =====
          _sectionTitle(context, "Account"),

          _settingsTile(
            context,
            icon: Icons.lock_outline,
            title: "Change Password",
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),

          _settingsTile(
            context,
            icon: Icons.notifications_outlined,
            title: "Notifications",
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),

          const SizedBox(height: 24),

          /// ===== LOGOUT =====
          _settingsTile(
            context,
            icon: Icons.logout,
            title: "Logout",
            color: Colors.red,
            onTap: () {
              Get.defaultDialog(
                title: "Logout",
                middleText: "Are you sure you want to logout?",
                confirm: ElevatedButton(
                  onPressed: () {
                    authController.logout();


                  },
                  child: const Text("Yes"),
                ),
                cancel: TextButton(
                  onPressed: Get.back,
                  child: const Text("Cancel"),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// ===== SECTION TITLE =====
  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.displayLarge?.copyWith(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// ===== SETTINGS TILE =====
  Widget _settingsTile(
      BuildContext context, {
        required IconData icon,
        required String title,
        Widget? trailing,
        VoidCallback? onTap,
        Color? color,
      }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor:
          (color ?? Theme.of(context).colorScheme.primary).withOpacity(0.1),
          child: Icon(
            icon,
            color: color ?? Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.displayLarge,
        ),
        trailing: trailing,
      ),
    );
  }
}
