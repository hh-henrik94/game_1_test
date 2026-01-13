import 'package:flutter/material.dart';
import 'package:buffalotrailslots/gen/assets.gen.dart';

/// Home page with custom bottom bar and tab navigation.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Full-screen background image (same for all tabs)
          Positioned.fill(
            child: Assets.images.home.homeBg.image(
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),

          // Content area (above bottom bar)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 137, // Height of bottom bar
            child: _buildTabContent(_selectedTabIndex),
          ),

          // Custom bottom bar (always visible, overlays above background)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomBar(screenSize.width),
          ),
        ],
      ),
    );
  }

  /// Builds the content for the selected tab.
  Widget _buildTabContent(int tabIndex) {
    // Placeholder content for each tab
    // Replace with actual tab content widgets
    return Container(
      color: Colors.transparent,
      child: Center(
        child: Text(
          'Tab ${tabIndex + 1} Content',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  /// Builds the custom bottom bar with background image and 4 tab buttons.
  Widget _buildBottomBar(double width) {
    return SizedBox(
      height: 137,
      width: width,
      child: Stack(
        children: [
          // Bottom bar background image
          Positioned.fill(
            child: Assets.images.home.bottom.image(
              fit: BoxFit.fill,
              filterQuality: FilterQuality.high,
            ),
          ),

          // Tab buttons (4 buttons as specified)
          Positioned.fill(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // First tab (selected by default): shop_select.png
                _buildTabButton(
                  index: 0,
                  selectedIcon: Assets.images.home.game,
                  unselectedIcon: Assets.images.home.gameUn,
                ),
                SizedBox(width: 21),
                // Second tab: energy_button_un.png (uses energy_select when selected)
                _buildTabButton(
                  index: 1,
                  selectedIcon: Assets.images.home.energySelect,
                  unselectedIcon: Assets.images.home.energyButtonUn,
                ),
                SizedBox(width: 21),
                // Third tab: shop_un.png (uses shop_select when selected)
                _buildTabButton(
                  index: 2,
                  selectedIcon: Assets.images.home.shopSelect,
                  unselectedIcon: Assets.images.home.shopUn,
                ),
                SizedBox(width: 21),
                // Fourth tab: settings_un.png (uses settings_select when selected)
                _buildTabButton(
                  index: 3,
                  selectedIcon: Assets.images.home.settingsSelect,
                  unselectedIcon: Assets.images.home.settingsUn,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds a single tab button.
  Widget _buildTabButton({
    required int index,
    required AssetGenImage selectedIcon,
    required AssetGenImage unselectedIcon,
  }) {
    final isSelected = _selectedTabIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: SizedBox(
        width: 48,
        height: 48,
        child: (isSelected ? selectedIcon : unselectedIcon).image(
          filterQuality: FilterQuality.high,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
