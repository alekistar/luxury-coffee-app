import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const CoffeeApp());
}

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Luxury Coffee',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0F0F10),
        brightness: Brightness.dark,
        fontFamily: 'SF Pro Display',
        useMaterial3: true,
      ),
      home: const CoffeeDemoShell(),
    );
  }
}

enum CoffeeSortOption { recommended, priceLowToHigh, priceHighToLow }

class CoffeeDemoShell extends StatefulWidget {
  const CoffeeDemoShell({super.key});

  @override
  State<CoffeeDemoShell> createState() => _CoffeeDemoShellState();
}

class _CoffeeDemoShellState extends State<CoffeeDemoShell> {
  final List<String> _categories = const [
    'Espresso',
    'Latte',
    'Cold Brew',
    'Pastries',
  ];

  final TextEditingController _searchController = TextEditingController();
  final Map<String, int> _cart = {};
  final Set<String> _favorites = {};

  int _selectedTab = 0;
  int _activeCategory = 0;
  bool _onlyFeatured = false;
  double _maxPrice = 10;
  CoffeeSortOption _sortOption = CoffeeSortOption.recommended;

  final List<CoffeeItem> _coffees = const [
    CoffeeItem(
      id: 'ethiopian-virgacheffe',
      name: 'Ethiopian Virgacheffe',
      subtitle: 'Floral & Bright, Citrus notes',
      description:
          'Single-origin espresso with jasmine aroma, citrus sparkle, and a silky finish.',
      category: 'Espresso',
      price: 6.50,
      rating: 4.8,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'signature-latte',
      name: 'Signature Latte',
      subtitle: 'Smooth & Creamy, Steamed Milk',
      description:
          'Our house-favorite latte: rich espresso, velvety milk, and sweet caramel notes.',
      category: 'Latte',
      price: 7.00,
      rating: 4.9,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1570968915860-54d5c301fa9f?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'sumatra-mandheling',
      name: 'Sumatra Mandheling',
      subtitle: 'Earthy & Bold, Spice undertones',
      description:
          'Deep-bodied roast layered with cocoa, warm spice, and a low-acid finish.',
      category: 'Espresso',
      price: 6.20,
      rating: 4.7,
      featured: false,
      imageUrl:
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'iced-vanilla-oat-latte',
      name: 'Iced Vanilla Oat Latte',
      subtitle: 'Refreshing, Madagascar Vanilla',
      description:
          'Cold, smooth, and naturally sweet with oat milk and fragrant vanilla bean.',
      category: 'Latte',
      price: 8.00,
      rating: 4.8,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'nitro-cold-brew',
      name: 'Nitro Cold Brew',
      subtitle: 'Creamy texture, naturally sweet',
      description:
          'Infused with nitrogen for a cascading pour and smooth, stout-like mouthfeel.',
      category: 'Cold Brew',
      price: 7.40,
      rating: 4.6,
      featured: false,
      imageUrl:
          'https://images.unsplash.com/photo-1461988091159-192b6df7054f?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'butter-croissant',
      name: 'Butter Croissant',
      subtitle: 'Flaky, artisan laminated pastry',
      description:
          'Freshly baked each morning with cultured butter and delicate layers.',
      category: 'Pastries',
      price: 4.20,
      rating: 4.9,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1623334044303-241021148842?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'midnight-ristretto',
      name: 'Midnight Ristretto',
      subtitle: 'Concentrated, dark cocoa finish',
      description:
          'A bold short pull with dense crema and bittersweet chocolate depth.',
      category: 'Espresso',
      price: 6.90,
      rating: 4.9,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1512568400610-62da28bc8a13?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'kenyan-aa-shot',
      name: 'Kenyan AA Shot',
      subtitle: 'Berry acidity, wine-like body',
      description:
          'Vibrant and structured with blackcurrant notes and silky mouthfeel.',
      category: 'Espresso',
      price: 6.70,
      rating: 4.7,
      featured: false,
      imageUrl:
          'https://images.unsplash.com/photo-1495774856032-8b90bbb32b32?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'hazelnut-velvet-latte',
      name: 'Hazelnut Velvet Latte',
      subtitle: 'Toasted hazelnut, velvety milk',
      description:
          'Creamy signature latte with nutty fragrance and rounded sweetness.',
      category: 'Latte',
      price: 7.80,
      rating: 4.8,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1521302080334-4bebac2763a6?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'rose-pistachio-latte',
      name: 'Rose Pistachio Latte',
      subtitle: 'Floral aroma, pistachio cream',
      description:
          'A luxe twist layered with rose essence and pistachio finish.',
      category: 'Latte',
      price: 8.40,
      rating: 4.6,
      featured: false,
      imageUrl:
          'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'vanilla-sweet-cold-brew',
      name: 'Vanilla Sweet Cream Cold Brew',
      subtitle: 'Smooth sweetness, slow steeped',
      description:
          'Cold steeped for 18 hours and topped with vanilla sweet cream foam.',
      category: 'Cold Brew',
      price: 7.90,
      rating: 4.8,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1447933601403-0c6688de566e?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'coconut-cold-brew',
      name: 'Coconut Cold Brew',
      subtitle: 'Tropical notes, silky texture',
      description:
          'Refreshing coconut infusion over crisp cold brew and light ice.',
      category: 'Cold Brew',
      price: 8.10,
      rating: 4.5,
      featured: false,
      imageUrl:
          'https://images.unsplash.com/photo-1485808191679-5f86510681a2?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'maple-cinnamon-cold-brew',
      name: 'Maple Cinnamon Cold Brew',
      subtitle: 'Spiced maple finish, smooth body',
      description:
          'Subtle maple sweetness balanced with cinnamon and cocoa tones.',
      category: 'Cold Brew',
      price: 8.30,
      rating: 4.7,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'pain-au-chocolat',
      name: 'Pain au Chocolat',
      subtitle: 'French butter layers, dark chocolate',
      description:
          'Classic laminated pastry with crisp exterior and soft chocolate core.',
      category: 'Pastries',
      price: 4.90,
      rating: 4.8,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1583338917451-face2751d52b?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'lemon-ricotta-danish',
      name: 'Lemon Ricotta Danish',
      subtitle: 'Bright citrus, creamy ricotta',
      description:
          'Buttery pastry topped with tangy lemon curd and whipped ricotta.',
      category: 'Pastries',
      price: 5.20,
      rating: 4.6,
      featured: false,
      imageUrl:
          'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=1000&q=80',
    ),
    CoffeeItem(
      id: 'cardamom-kouign-amann',
      name: 'Cardamom Kouign-Amann',
      subtitle: 'Caramelized crust, warm spice',
      description:
          'Crisp laminated Breton pastry finished with aromatic cardamom sugar.',
      category: 'Pastries',
      price: 5.40,
      rating: 4.9,
      featured: true,
      imageUrl:
          'https://images.unsplash.com/photo-1509365465985-25d11c17e812?auto=format&fit=crop&w=1000&q=80',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CoffeeItem> get _filteredCoffees {
    final String activeCategory = _categories[_activeCategory];
    final String query = _searchController.text.trim().toLowerCase();

    final List<CoffeeItem> filtered = _coffees.where((coffee) {
      final bool categoryMatch = coffee.category == activeCategory;
      final bool textMatch =
          query.isEmpty ||
          coffee.name.toLowerCase().contains(query) ||
          coffee.subtitle.toLowerCase().contains(query) ||
          coffee.description.toLowerCase().contains(query) ||
          coffee.category.toLowerCase().contains(query);
      final bool featureMatch = !_onlyFeatured || coffee.featured;
      final bool priceMatch = coffee.price <= _maxPrice;
      return categoryMatch && textMatch && featureMatch && priceMatch;
    }).toList();

    switch (_sortOption) {
      case CoffeeSortOption.priceLowToHigh:
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case CoffeeSortOption.priceHighToLow:
        filtered.sort((a, b) => b.price.compareTo(a.price));
      case CoffeeSortOption.recommended:
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return filtered;
  }

  List<CoffeeItem> get _cartItems =>
      _coffees.where((c) => _cart.containsKey(c.id)).toList();

  int get _cartCount => _cart.values.fold<int>(0, (sum, qty) => sum + qty);

  double get _cartTotal => _cartItems.fold<double>(
    0,
    (sum, item) => sum + item.price * (_cart[item.id] ?? 0),
  );

  void _showToast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF232326),
          duration: const Duration(milliseconds: 1400),
        ),
      );
  }

  void _addToCart(CoffeeItem item) {
    setState(() {
      _cart.update(item.id, (value) => value + 1, ifAbsent: () => 1);
    });
    _showToast('${item.name} added to cart');
  }

  void _updateCartQty(String itemId, int delta) {
    setState(() {
      final int next = (_cart[itemId] ?? 0) + delta;
      if (next <= 0) {
        _cart.remove(itemId);
      } else {
        _cart[itemId] = next;
      }
    });
  }

  void _toggleFavorite(CoffeeItem item) {
    setState(() {
      if (_favorites.contains(item.id)) {
        _favorites.remove(item.id);
      } else {
        _favorites.add(item.id);
      }
    });
  }

  Future<void> _openFilters() async {
    bool tempFeatured = _onlyFeatured;
    double tempPrice = _maxPrice;
    CoffeeSortOption tempSort = _sortOption;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                12,
                16,
                16 + MediaQuery.of(context).viewInsets.bottom,
              ),
              child: _GlassContainer(
                borderRadius: BorderRadius.circular(24),
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Refine your brew',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.white.withValues(alpha: 0.95),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile.adaptive(
                      value: tempFeatured,
                      contentPadding: EdgeInsets.zero,
                      activeColor: const Color(0xFFEFC980),
                      title: const Text('Only show featured picks'),
                      onChanged: (value) =>
                          setModalState(() => tempFeatured = value),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Max price: \$${tempPrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Slider(
                      min: 4,
                      max: 12,
                      value: tempPrice,
                      activeColor: const Color(0xFFEFC980),
                      inactiveColor: Colors.white24,
                      onChanged: (value) =>
                          setModalState(() => tempPrice = value),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: CoffeeSortOption.values.map((option) {
                        final bool selected = option == tempSort;
                        return ChoiceChip(
                          label: Text(_sortLabel(option)),
                          selected: selected,
                          onSelected: (_) =>
                              setModalState(() => tempSort = option),
                          selectedColor: const Color(0xFFEFC980),
                          backgroundColor: Colors.white.withValues(alpha: 0.1),
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.25),
                          ),
                          labelStyle: TextStyle(
                            color: selected ? Colors.black87 : Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                _onlyFeatured = false;
                                _maxPrice = 12;
                                _sortOption = CoffeeSortOption.recommended;
                              });
                              Navigator.pop(context);
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.28),
                              ),
                            ),
                            child: const Text('Reset'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {
                              setState(() {
                                _onlyFeatured = tempFeatured;
                                _maxPrice = tempPrice;
                                _sortOption = tempSort;
                              });
                              Navigator.pop(context);
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFEFC980),
                              foregroundColor: Colors.black87,
                            ),
                            child: const Text('Apply'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _sortLabel(CoffeeSortOption option) {
    return switch (option) {
      CoffeeSortOption.recommended => 'Recommended',
      CoffeeSortOption.priceLowToHigh => 'Price: Low to High',
      CoffeeSortOption.priceHighToLow => 'Price: High to Low',
    };
  }

  void _openItemDetails(CoffeeItem item) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(14),
          child: _GlassContainer(
            borderRadius: BorderRadius.circular(24),
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    height: 190,
                    width: double.infinity,
                    child: _SmartNetworkImage(
                      url: item.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.86),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      '\$${item.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '★ ${item.rating.toStringAsFixed(1)}',
                      style: const TextStyle(
                        color: Color(0xFFEFC980),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      _addToCart(item);
                    },
                    icon: const Icon(Icons.add_shopping_cart_rounded),
                    label: const Text('Add to cart'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFEFC980),
                      foregroundColor: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget body = switch (_selectedTab) {
      0 => CoffeeHomeScreen(
        searchController: _searchController,
        categories: _categories,
        activeCategory: _activeCategory,
        onCategoryTap: (index) => setState(() => _activeCategory = index),
        coffees: _filteredCoffees,
        onSearchChanged: (_) => setState(() {}),
        onAdd: _addToCart,
        onOpenItem: _openItemDetails,
        onToggleFavorite: _toggleFavorite,
        favorites: _favorites,
        onOpenFilters: _openFilters,
        onOpenNotifications: () => _showToast('No new notifications'),
      ),
      1 => ExploreScreen(
        coffees: _coffees,
        onAdd: _addToCart,
        onOpenItem: _openItemDetails,
        favorites: _favorites,
        onToggleFavorite: _toggleFavorite,
      ),
      2 => OrdersScreen(
        cartItems: _cartItems,
        quantities: _cart,
        onIncrement: (item) => _updateCartQty(item.id, 1),
        onDecrement: (item) => _updateCartQty(item.id, -1),
        onClear: () => setState(_cart.clear),
        total: _cartTotal,
        onCheckout: () {
          if (_cart.isEmpty) {
            _showToast('Your cart is empty');
            return;
          }
          setState(_cart.clear);
          _showToast('Demo order placed successfully ☕️');
        },
      ),
      _ => ProfileScreen(
        totalOrders: 23,
        loyaltyPoints: 1240,
        onActionTap: (action) => _showToast('$action tapped'),
      ),
    };

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const _SmartNetworkImage(
            url:
                'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1600&q=80',
            fit: BoxFit.cover,
            isBackground: true,
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(7, 7, 8, 0.58),
                  Color.fromRGBO(9, 9, 10, 0.88),
                  Color(0xFF0B0B0C),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Column(
                children: [
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      child: body,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _BottomGlassNav(
                    selectedIndex: _selectedTab,
                    cartCount: _cartCount,
                    onTap: (index) => setState(() => _selectedTab = index),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CoffeeHomeScreen extends StatelessWidget {
  const CoffeeHomeScreen({
    required this.searchController,
    required this.categories,
    required this.activeCategory,
    required this.onCategoryTap,
    required this.coffees,
    required this.onSearchChanged,
    required this.onAdd,
    required this.onOpenItem,
    required this.onToggleFavorite,
    required this.favorites,
    required this.onOpenFilters,
    required this.onOpenNotifications,
    super.key,
  });

  final TextEditingController searchController;
  final List<String> categories;
  final int activeCategory;
  final ValueChanged<int> onCategoryTap;
  final List<CoffeeItem> coffees;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<CoffeeItem> onAdd;
  final ValueChanged<CoffeeItem> onOpenItem;
  final ValueChanged<CoffeeItem> onToggleFavorite;
  final Set<String> favorites;
  final VoidCallback onOpenFilters;
  final VoidCallback onOpenNotifications;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TopHeader(onNotificationsTap: onOpenNotifications),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _SearchField(
                controller: searchController,
                onChanged: onSearchChanged,
              ),
            ),
            const SizedBox(width: 10),
            _FilterButton(onTap: onOpenFilters),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 42,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final bool isActive = index == activeCategory;
              return InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => onCategoryTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: isActive
                        ? Colors.white.withValues(alpha: 0.16)
                        : Colors.white.withValues(alpha: 0.08),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.18),
                    ),
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      color: isActive
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.82),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        if (coffees.isEmpty)
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.search_off_rounded,
                    size: 48,
                    color: Colors.white54,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'No blends match your taste yet.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Expanded(
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: coffees.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.74,
              ),
              itemBuilder: (context, index) {
                final item = coffees[index];
                return CoffeeCard(
                  item: item,
                  isFavorite: favorites.contains(item.id),
                  onTap: () => onOpenItem(item),
                  onAdd: () => onAdd(item),
                  onFavorite: () => onToggleFavorite(item),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _TopHeader extends StatelessWidget {
  const _TopHeader({required this.onNotificationsTap});

  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Morning, Elias',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.1,
                  fontFamily: 'Georgia',
                  color: Colors.white.withValues(alpha: 0.95),
                  height: 1.05,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Playfair Display, 26pt',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onNotificationsTap,
          child: _GlassContainer(
            height: 54,
            width: 54,
            borderRadius: BorderRadius.circular(18),
            child: Icon(
              Icons.notifications_none_rounded,
              color: Colors.white.withValues(alpha: 0.88),
              size: 28,
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return _GlassContainer(
      height: 52,
      borderRadius: BorderRadius.circular(18),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.white),
        cursorColor: const Color(0xFFEFC980),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: 'Search our exquisite blends...',
          hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.62),
            fontSize: 16,
          ),
          icon: Icon(
            Icons.search_rounded,
            size: 24,
            color: Colors.white.withValues(alpha: 0.7),
          ),
          suffixIcon: controller.text.isEmpty
              ? null
              : IconButton(
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                  icon: const Icon(Icons.close_rounded, color: Colors.white70),
                ),
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: _GlassContainer(
        height: 52,
        width: 52,
        borderRadius: BorderRadius.circular(16),
        child: Icon(
          Icons.tune_rounded,
          size: 24,
          color: Colors.white.withValues(alpha: 0.86),
        ),
      ),
    );
  }
}

class CoffeeCard extends StatelessWidget {
  const CoffeeCard({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.onTap,
    required this.onAdd,
    required this.onFavorite,
  });

  final CoffeeItem item;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onAdd;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      onLongPress: onFavorite,
      child: _GlassContainer(
        borderRadius: BorderRadius.circular(20),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _SmartNetworkImage(url: item.imageUrl, fit: BoxFit.cover),
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.black.withValues(alpha: 0.42),
                        ),
                        child: Text(
                          'Unsplash',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.92),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white.withValues(alpha: 0.95),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              item.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                height: 1.2,
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.78),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '\$${item.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: onAdd,
                  borderRadius: BorderRadius.circular(12),
                  child: _GlassContainer(
                    height: 38,
                    width: 38,
                    borderRadius: BorderRadius.circular(12),
                    child: const Icon(Icons.add_rounded, size: 23),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomGlassNav extends StatelessWidget {
  const _BottomGlassNav({
    required this.selectedIndex,
    required this.onTap,
    required this.cartCount,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;
  final int cartCount;

  @override
  Widget build(BuildContext context) {
    return _GlassContainer(
      height: 76,
      borderRadius: BorderRadius.circular(20),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.home_rounded,
            label: 'Home',
            active: selectedIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            icon: Icons.search_rounded,
            label: 'Explore',
            active: selectedIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavItem(
            icon: Icons.receipt_long_rounded,
            label: 'Orders',
            active: selectedIndex == 2,
            badgeCount: cartCount,
            onTap: () => onTap(2),
          ),
          _NavItem(
            icon: Icons.person_outline_rounded,
            label: 'Profile',
            active: selectedIndex == 3,
            onTap: () => onTap(3),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
    this.badgeCount = 0,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final Color color = active
        ? const Color(0xFFEFC980)
        : Colors.white.withValues(alpha: 0.72);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: SizedBox(
        width: 66,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, color: color, size: 24),
                if (badgeCount > 0)
                  Positioned(
                    right: -9,
                    top: -8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFC980),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        badgeCount > 9 ? '9+' : '$badgeCount',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({
    required this.coffees,
    required this.onAdd,
    required this.onOpenItem,
    required this.favorites,
    required this.onToggleFavorite,
    super.key,
  });

  final List<CoffeeItem> coffees;
  final ValueChanged<CoffeeItem> onAdd;
  final ValueChanged<CoffeeItem> onOpenItem;
  final Set<String> favorites;
  final ValueChanged<CoffeeItem> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('explore-screen'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Explore all signatures',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: Colors.white.withValues(alpha: 0.96),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            itemCount: coffees.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = coffees[index];
              return _ExploreListTile(
                item: item,
                isFavorite: favorites.contains(item.id),
                onTap: () => onOpenItem(item),
                onAdd: () => onAdd(item),
                onFavorite: () => onToggleFavorite(item),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ExploreListTile extends StatelessWidget {
  const _ExploreListTile({
    required this.item,
    required this.isFavorite,
    required this.onTap,
    required this.onAdd,
    required this.onFavorite,
  });

  final CoffeeItem item;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onAdd;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: _GlassContainer(
        borderRadius: BorderRadius.circular(18),
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 78,
                height: 78,
                child: _SmartNetworkImage(
                  url: item.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '\$${item.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  onPressed: onFavorite,
                  icon: Icon(
                    isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFavorite
                        ? const Color(0xFFFF7F8E)
                        : Colors.white70,
                  ),
                ),
                IconButton(
                  onPressed: onAdd,
                  icon: const Icon(
                    Icons.add_circle_rounded,
                    color: Color(0xFFEFC980),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({
    required this.cartItems,
    required this.quantities,
    required this.onIncrement,
    required this.onDecrement,
    required this.onClear,
    required this.total,
    required this.onCheckout,
    super.key,
  });

  final List<CoffeeItem> cartItems;
  final Map<String, int> quantities;
  final ValueChanged<CoffeeItem> onIncrement;
  final ValueChanged<CoffeeItem> onDecrement;
  final VoidCallback onClear;
  final double total;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('orders-screen'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Your Order',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: Colors.white.withValues(alpha: 0.96),
              ),
            ),
            const Spacer(),
            if (cartItems.isNotEmpty)
              TextButton(onPressed: onClear, child: const Text('Clear all')),
          ],
        ),
        const SizedBox(height: 10),
        if (cartItems.isEmpty)
          Expanded(
            child: Center(
              child: Text(
                'No items yet. Add your first coffee ☕️',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.82)),
              ),
            ),
          )
        else
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: cartItems.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = cartItems[index];
                final int qty = quantities[item.id] ?? 0;
                return _GlassContainer(
                  borderRadius: BorderRadius.circular(16),
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          width: 64,
                          height: 64,
                          child: _SmartNetworkImage(
                            url: item.imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text('\$${item.price.toStringAsFixed(2)} each'),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => onDecrement(item),
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        '$qty',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      IconButton(
                        onPressed: () => onIncrement(item),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        const SizedBox(height: 8),
        _GlassContainer(
          borderRadius: BorderRadius.circular(16),
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            children: [
              Text(
                'Total: \$${total.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              FilledButton(
                onPressed: onCheckout,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFEFC980),
                  foregroundColor: Colors.black,
                ),
                child: const Text('Checkout'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    required this.totalOrders,
    required this.loyaltyPoints,
    required this.onActionTap,
    super.key,
  });

  final int totalOrders;
  final int loyaltyPoints;
  final ValueChanged<String> onActionTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('profile-screen'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Profile',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: Colors.white.withValues(alpha: 0.96),
          ),
        ),
        const SizedBox(height: 10),
        _GlassContainer(
          borderRadius: BorderRadius.circular(18),
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: Color(0xFFEFC980),
                child: Icon(Icons.person, color: Colors.black, size: 28),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Elias Morgan',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text('elias@luxecoffee.demo'),
                  ],
                ),
              ),
              Text('⭐ $loyaltyPoints'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _ProfileActionTile(
          icon: Icons.workspace_premium_rounded,
          title: 'Loyalty Rewards',
          subtitle: '$loyaltyPoints points available',
          onTap: () => onActionTap('Loyalty Rewards'),
        ),
        _ProfileActionTile(
          icon: Icons.receipt_long_rounded,
          title: 'Order History',
          subtitle: '$totalOrders completed orders',
          onTap: () => onActionTap('Order History'),
        ),
        _ProfileActionTile(
          icon: Icons.credit_card_rounded,
          title: 'Payment Methods',
          subtitle: 'Visa •••• 2841',
          onTap: () => onActionTap('Payment Methods'),
        ),
        _ProfileActionTile(
          icon: Icons.settings_rounded,
          title: 'Preferences',
          subtitle: 'Theme, notifications, addresses',
          onTap: () => onActionTap('Preferences'),
        ),
      ],
    );
  }
}

class _ProfileActionTile extends StatelessWidget {
  const _ProfileActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: _GlassContainer(
          borderRadius: BorderRadius.circular(16),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(icon, color: const Color(0xFFEFC980)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.78),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassContainer extends StatelessWidget {
  const _GlassContainer({
    this.height,
    this.width,
    required this.borderRadius,
    this.padding,
    this.child,
  });

  final double? height;
  final double? width;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry? padding;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: height,
          width: width,
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.20),
                Colors.white.withValues(alpha: 0.08),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.32),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _SmartNetworkImage extends StatelessWidget {
  const _SmartNetworkImage({
    required this.url,
    this.fit = BoxFit.cover,
    this.isBackground = false,
  });

  final String url;
  final BoxFit fit;
  final bool isBackground;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const _ShimmerPlaceholder();
      },
      errorBuilder: (_, _, _) => _fallback(),
    );
  }

  Widget _fallback() {
    if (isBackground) {
      return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E1713), Color(0xFF110F0E), Color(0xFF0B0B0C)],
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF8A6A52).withValues(alpha: 0.65),
            const Color(0xFF3E2D21).withValues(alpha: 0.85),
          ],
        ),
      ),
      alignment: Alignment.center,
      child: const Icon(Icons.coffee_rounded, size: 34, color: Colors.white70),
    );
  }
}

class _ShimmerPlaceholder extends StatefulWidget {
  const _ShimmerPlaceholder();

  @override
  State<_ShimmerPlaceholder> createState() => _ShimmerPlaceholderState();
}

class _ShimmerPlaceholderState extends State<_ShimmerPlaceholder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final double t = _controller.value;
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1 + (2 * t), -0.2),
              end: Alignment(1 + (2 * t), 0.2),
              colors: const [
                Color(0xFF3B3029),
                Color(0xFF6C5848),
                Color(0xFF3B3029),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CoffeeItem {
  const CoffeeItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.featured,
    required this.imageUrl,
  });

  final String id;
  final String name;
  final String subtitle;
  final String description;
  final String category;
  final double price;
  final double rating;
  final bool featured;
  final String imageUrl;
}
