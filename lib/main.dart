import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:reals/Controller/AuthController.dart';

import 'package:reals/view/LoginPage.dart';

import 'Controller/ThemeController.dart';
import 'Themes/Theme.dart';
import 'lang/translation.dart';

import 'view/OffersListPage.dart';
import 'view/OrdersPage.dart';
import 'view/RealListPage.dart';
import 'view/Setting.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(ThemeController(), permanent: true);

  runApp(const MyApp());
}

/* ========================= APP ========================= */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final String langCode = box.read('lang') ?? 'en';
    final String countryCode = box.read('country') ?? 'US';

    return Obx(() {
      final themeController = Get.find<ThemeController>();
      final AuthController authController = Get.put(AuthController());
      String? token = authController.boxx.read("token");
      // final  token  = authController.boxx;
      print("bbb $token");
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        translations: AppTranslation(),
        locale: Locale(langCode, countryCode),
        fallbackLocale: const Locale('en', 'US'),
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode:
        themeController.isDark.value ? ThemeMode.dark : ThemeMode.light,

        //home: LoginPage(),
       // home: LoginPage (),

        initialRoute: token != null ? '/home' : '/login',
        getPages: [
          GetPage(name: '/login', page: () => LoginPage()),
          GetPage(name: '/home', page: () => const HomePage()),
        ],


      );
    });
  }
}

/* ========================= HOME ========================= */

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  final List<Widget> pages =  [
    RealListPage(),
    const OffersListPageUltimate(),
    //ChatWidget(),
    //ApiKeyTesterPage(),
    OrdersPage(),
    Setting(),
  ];

  final List<NavItem> navItems =  [
    NavItem(Icons.home_outlined, 'home'.tr, ),
    NavItem(Icons.local_offer_outlined, 'Offers'.tr,),
    NavItem(Icons.shopping_cart_outlined, 'orders'.tr,),

    NavItem(Icons.settings_outlined, 'settings'.tr,),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      /// AppBar
      appBar: AppBar(
        elevation: 0,
        backgroundColor: theme.appBarTheme.backgroundColor,
        title: Text(
          navItems[currentIndex].label,
          style: Theme.of(context).textTheme.displaySmall
        ),
        centerTitle: true,
      ),

      /// Pages
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      /// Bottom Nav
      bottomNavigationBar: CustomBottomNav(
        items: navItems,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        colors: colors,
      ),
    );
  }
}

/* ========================= BOTTOM NAV ========================= */

class CustomBottomNav extends StatelessWidget {
  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final ColorScheme colors;

  const CustomBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      height: 70,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            color: colors.shadow.withOpacity(0.2),
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final bool isSelected = currentIndex == index;
          final item = items[index];

          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                  colors: [
                    colors.primary,
                    colors.primaryContainer,
                  ],
                )
                    : null,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Icon(
                    item.icon,
                    size: isSelected ? 28 : 24,
                    color: isSelected
                        ? colors.onPrimary
                        : colors.onSurface,
                  ),
                  if (isSelected)
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Text(
                        item.label,
                        style:  Theme.of(context).textTheme.displaySmall
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

/* ========================= MODEL ========================= */

class NavItem {
  final IconData icon;
  final String label;
  const NavItem(this.icon, this.label);
}
