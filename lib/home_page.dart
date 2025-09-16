import 'package:flutter/material.dart';
import 'common/constants.dart';
import 'product_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 12),
              _buildSearchBar(context),
              const SizedBox(height: 12),
              _buildBannerSlider(context),
              const SizedBox(height: 16),
              _buildFeaturedCategories(context),
              const SizedBox(height: 8),
              _buildFeaturedBrands(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: AppColors.brandYellow,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding, vertical: 14),
      child: Row(
        children: [
          RichText(
            text: TextSpan(
              children: const [
                TextSpan(
                  text: 'mart',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                TextSpan(
                  text: 'fury',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite, color: Colors.black),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.compare_arrows, color: Colors.black),
              ),
              Positioned(
                right: 6,
                top: 6,
                child: _buildBadge(2),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(int count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      margin: const EdgeInsets.only(top: 15, right: 0),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: AppStrings.searchHint,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radius),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: AppColors.searchButton,
              borderRadius: BorderRadius.circular(AppSizes.radius),
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search, color: Colors.white),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBannerSlider(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding),
      child: Column(
        children: [
          _BannerItem(
            height: 150,
            radius: 8,
            label: 'FABRIC BED DISCOUNT 25% OFF',
            imagePath: AppAssets.placeholder,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProductDetailPage()),
              );
            },
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _BannerItem(
                  height: 100,
                  radius: 8,
                  label: 'iPhone 6+ 32Gb 40% OFF',
                  imagePath: AppAssets.placeholder,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _BannerItem(
                  height: 100,
                  radius: 8,
                  label: 'Unio Leather Bags 20% OFF',
                  imagePath: AppAssets.placeholder,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, {Widget? trailing}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding, vertical: 8),
      child: Row(
        children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const Spacer(),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _buildFeaturedCategories(BuildContext context) {
    final categories = [
      (Icons.tv, AppStrings.catElectronics),
      (Icons.short_text, AppStrings.catClothing),
      (Icons.computer, AppStrings.catComputers),
      (Icons.kitchen, AppStrings.catHomeKitchen),
      (Icons.spa, AppStrings.catHealthBeauty),
      (Icons.watch_outlined, AppStrings.catJewelryWatch),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          AppStrings.featuredCategories,
          trailing: Text('1/2', style: TextStyle(color: AppColors.textSecondary)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (context, index) {
              final (icon, label) = categories[index];
              return _CategoryItem(iconData: icon, label: label);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedBrands(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(AppStrings.featuredBrands),
        SizedBox(
          height: 80,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.padding),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.radius),
                child: Image.asset(AppAssets.placeholder, width: 120, height: 60, fit: BoxFit.cover),
              );
            },
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemCount: 10,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        const BottomNavigationBarItem(icon: Icon(Icons.category_outlined), label: 'Categories'),
        const BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), label: 'Explorer'),
        BottomNavigationBarItem(
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.shopping_cart_outlined),
              Positioned(right: -6, top: -2, child: _buildBadge(3)),
            ],
          ),
          label: 'Cart',
        ),
        const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final IconData iconData;
  final String label;
  const _CategoryItem({required this.iconData, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: Icon(iconData, size: 36, color: Colors.black87),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _BannerItem extends StatelessWidget {
  final double height;
  final double radius;
  final String label;
  final String imagePath;
  final VoidCallback? onTap;
  const _BannerItem({required this.height, required this.radius, required this.label, required this.imagePath, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _SafeImageAsset(path: imagePath),
              Container(color: Colors.black.withOpacity(0.18)),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    label,
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _SafeImageAsset extends StatelessWidget {
  final String path;
  const _SafeImageAsset({required this.path});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey.shade300,
          alignment: Alignment.center,
          child: const Text('Image not found', style: TextStyle(color: Colors.black54)),
        );
      },
    );
  }
}


