import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard_screen.dart';
import 'screens/marketplace_screen.dart';
import 'screens/market_intelligence_screen.dart';
import 'screens/logistics_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/sell_listing_screen.dart';
import 'screens/cart_screen.dart';
import 'package:provider/provider.dart';
import 'providers/market_provider.dart';
import 'providers/trade_provider.dart';
import 'providers/logistics_provider.dart';
import 'providers/user_provider.dart';
import 'providers/cart_provider.dart';
import 'screens/role_selection_screen.dart';
import 'providers/admin_provider.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/admin/admin_user_management_screen.dart';
import 'screens/admin/admin_listing_management_screen.dart';
import 'screens/admin/admin_logistics_management_screen.dart';
import 'screens/admin/admin_order_management_screen.dart';
import 'screens/admin/admin_market_intelligence_screen.dart';
import 'screens/admin/admin_security_activity_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MarketProvider()),
        ChangeNotifierProvider(create: (_) => TradeProvider()), 
        ChangeNotifierProvider(create: (_) => LogisticsProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AdminProvider()),
      ],
      child: const AgriTradeApp(),
    ),
  );
}

class AgriTradeApp extends StatelessWidget {
  const AgriTradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgriTrade Connect',
      theme: AppTheme.lightTheme,
      home: Consumer<UserProvider>(
        builder: (context, user, child) {
          return user.isAuthenticated ? const MainLayout() : const RoleSelectionScreen();
        },
      ),
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  List<Widget> _getScreens(UserRole? role) {
    switch (role) {
      case UserRole.buyer:
        return [
          const DashboardScreen(),
          const MarketplaceScreen(),
          const LogisticsScreen(),
          const ProfileScreen(),
        ];
      case UserRole.farmer:
        return [
          const DashboardScreen(),
          const SellListingScreen(),
          const LogisticsScreen(),
          const ProfileScreen(),
        ];
      case UserRole.driver:
        return [
          const DashboardScreen(),
          const LogisticsScreen(),
          const ProfileScreen(),
        ];
      case UserRole.admin:
        return [
          const AdminDashboardScreen(),
          const AdminUserManagementScreen(),
          const AdminListingManagementScreen(),
          const AdminLogisticsManagementScreen(),
          const AdminOrderManagementScreen(),
          const AdminMarketIntelligenceScreen(),
          const AdminSecurityActivityScreen(),
        ];
      default:
        return [
          const DashboardScreen(),
          const ProfileScreen(),
        ];
    }
  }

  List<NavigationDestination> _getDestinations(UserRole? role) {
    final List<NavigationDestination> common = [
      NavigationDestination(
        icon: const Icon(Icons.dashboard_outlined),
        selectedIcon: const Icon(Icons.dashboard, color: Colors.white),
        label: 'Home',
      ),
    ];

    final List<NavigationDestination> market = [
      NavigationDestination(
        icon: const Icon(Icons.storefront_outlined),
        selectedIcon: const Icon(Icons.storefront, color: Colors.white),
        label: 'Market',
      ),
    ];

    final List<NavigationDestination> sell = [
      NavigationDestination(
        icon: const Icon(Icons.add_circle_outline),
        selectedIcon: const Icon(Icons.add_circle, color: Colors.white),
        label: 'Sell',
      ),
    ];

    final List<NavigationDestination> logistics = [
      NavigationDestination(
        icon: const Icon(Icons.local_shipping_outlined),
        selectedIcon: const Icon(Icons.local_shipping, color: Colors.white),
        label: 'Logistics',
      ),
    ];

    final List<NavigationDestination> profile = [
      NavigationDestination(
        icon: const Icon(Icons.person_outline),
        selectedIcon: const Icon(Icons.person, color: Colors.white),
        label: 'Profile',
      ),
    ];

    switch (role) {
      case UserRole.buyer:
        return [...common, ...market, ...logistics, ...profile];
      case UserRole.farmer:
        return [...common, ...sell, ...logistics, ...profile];
      case UserRole.driver:
        return [...common, ...logistics, ...profile];
      case UserRole.admin:
        // Admin uses the Drawer for all modules, so bottom destinations are just placeholders
        return [...common, ...profile];
      default:
        return [...common, ...profile];
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final role = userProvider.selectedRole;
    final screens = _getScreens(role);
    final destinations = _getDestinations(role);

    int currentIndex = userProvider.navigationIndex;
    
    // Safety check for navigation index bounds
    if (currentIndex >= screens.length) {
      currentIndex = 0;
    }

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      // Hide bottom navigation for admins to prioritize drawer-based module navigation
      bottomNavigationBar: role == UserRole.admin 
        ? null 
        : NavigationBar(
            backgroundColor: AppTheme.surface,
            indicatorColor: AppTheme.primary,
            selectedIndex: currentIndex,
            onDestinationSelected: (index) {
              userProvider.setNavigationIndex(index);
            },
            destinations: destinations,
          ),
      drawer: role == UserRole.admin ? const AdminDrawer() : null,
    );
  }
}

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final theme = Theme.of(context);

    return Drawer(
      backgroundColor: AppTheme.background,
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: AppTheme.primary),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.admin_panel_settings, color: AppTheme.primary, size: 30),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Admin Terminal',
                    style: theme.textTheme.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildTile(context, Icons.dashboard, 'Overview', 0),
                _buildTile(context, Icons.people, 'Users & Roles', 1),
                _buildTile(context, Icons.inventory, 'Commodities', 2),
                _buildTile(context, Icons.local_shipping, 'Logistics', 3),
                _buildTile(context, Icons.payments, 'Transactions', 4),
                _buildTile(context, Icons.analytics, 'Intelligence', 5),
                _buildTile(context, Icons.security, 'Security', 6),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text('Exit Admin', style: TextStyle(color: Colors.red)),
                  onTap: () {
                    userProvider.logout();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(BuildContext context, IconData icon, String title, int index) {
    final userProvider = Provider.of<UserProvider>(context);
    final isSelected = userProvider.navigationIndex == index;
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppTheme.primary : AppTheme.onSurfaceVariant),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? AppTheme.primary : AppTheme.onSurface,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      onTap: () {
        userProvider.setNavigationIndex(index);
        Navigator.pop(context); // Close drawer
      },
      selected: isSelected,
      selectedTileColor: AppTheme.primary.withOpacity(0.1),
    );
  }
}
