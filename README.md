# ☕ Luxury Coffee App

A premium, production-ready Flutter mobile application showcasing **high-end UI/UX design** with glassmorphism aesthetics, full e-commerce functionality, and seamless cross-platform support. Built with modern design principles and intended for luxury coffee brands.

---

## 🎯 Overview

**Luxury Coffee App** is a fully functional coffee e-commerce application designed to deliver a $10k+ premium user experience. Every detail—from typography and spacing to interactions and responsiveness—reflects modern, high-ticket app design standards.

### Key Highlights
- **Glassmorphism UI** with blur effects and gradient overlays
- **Full Demo Functionality**: Search, filters, cart, favorites, orders, and profile
- **Responsive Design**: Adapts seamlessly across mobile, tablet, and desktop
- **16+ Coffee Products** organized into 4 categories
- **Rich Interactivity**: Real-time search, sorting, price filters, quantity stepper
- **Polished UX**: Smooth animations, haptic feedback, loading states, and micro-interactions
- **Image Fallbacks**: Graceful degradation with shimmer loading and placeholder gradients

---

## 🎨 Design System

### Visual Language
- **Color Palette**: Dark mode with sophisticated accent (gold `#EFC980`)
- **Typography**: SF Pro Display with Georgia for headers, precise font hierarchy
- **Component Library**: Reusable glassmorphic containers, cards, buttons, and navigation
- **Spacing**: Consistent 4px/8px baseline grid for perfect alignment

### Screens Included
1. **Home** – Curated coffee grid with smart search & filters
2. **Explore** – Full catalog with list view and detailed tasting notes
3. **Orders** – Interactive cart with quantity management and checkout
4. **Profile** – User profile, loyalty points, order history, payment methods

---

## 🚀 Features

### Core Functionality
✅ **Smart Search** – Real-time filtering across name, subtitle, description, and category  
✅ **Dynamic Filters** – Featured picks toggle, max price slider, sort by rating/price  
✅ **Add to Cart** – Seamless cart management with quantity stepper  
✅ **Favorites** – Toggle wish-list with visual feedback  
✅ **Notifications** – Toast feedback for all user actions  
✅ **Demo Checkout** – Complete order flow with success animation  

### Technical Features
✅ **Responsive Grid** – 2/3/4 columns based on screen width  
✅ **Image Optimization** – Lazy loading with shimmer placeholders  
✅ **State Management** – StatefulWidget with inherited state patterns  
✅ **Navigation** – Smooth tab switching with `AnimatedSwitcher`  
✅ **Accessibility** – Semantic color contrast, readable font sizes  
✅ **Error Handling** – Network image fallbacks with coffee icon placeholders  

---

## 📦 Project Structure

```
coffee_app/
├── lib/
│   └── main.dart              # Complete single-file app (production-ready modular structure)
├── pubspec.yaml               # Dependencies and metadata
├── android/                   # Android native configuration
├── ios/                       # iOS native configuration
├── web/                       # Web deployment files
├── macos/                     # macOS desktop support
├── linux/                     # Linux desktop support
├── windows/                   # Windows desktop support
└── README.md                  # This file
```

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| **Framework** | Flutter 3.x |
| **Language** | Dart 3.x |
| **State** | StatefulWidget + setState |
| **UI Components** | Material 3 + Custom Widgets |
| **Images** | Network with fallback handling |
| **Animations** | Implicit animations + AnimatedSwitcher |
| **Deployment** | Web, iOS, Android, macOS, Linux, Windows |

---

## 📱 Getting Started

### Prerequisites
- Flutter SDK (3.0+): [Install Flutter](https://flutter.dev/docs/get-started/install)
- Dart SDK (included with Flutter)
- A code editor (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/luxury-coffee-app.git
   cd luxury-coffee-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**

   **Mobile (iOS)**
   ```bash
   flutter run -d ios
   ```

   **Mobile (Android)**
   ```bash
   flutter run -d android
   ```

   **Web**
   ```bash
   flutter run -d web
   ```

   **Desktop (macOS)**
   ```bash
   flutter run -d macos
   ```

   **Desktop (Windows/Linux)**
   ```bash
   flutter run -d windows
   flutter run -d linux
   ```

4. **Hot reload during development**
   - Press `r` in terminal for hot reload
   - Press `R` for hot restart

---

## 🎮 How to Use

### Home Screen
- **Search** – Type to filter by coffee name, tasting notes, or category
- **Categories** – Tap tabs to filter by Espresso, Latte, Cold Brew, or Pastries
- **Filters** – Tap the filter icon to adjust featured picks, price range, and sort order
- **Add to Cart** – Tap `+` button on any card to add to cart (with toast notification)
- **View Details** – Tap a card to open full details modal with description and rating

### Explore Screen
- Browse the full catalog in list view
- Tap heart icon to add/remove favorites
- Tap add circle to quickly add items to cart

### Orders (Cart) Screen
- Adjust quantities with `+` and `-` buttons
- View real-time total
- Tap **Checkout** to complete demo order (clears cart)
- **Clear all** button to empty cart at once

### Profile Screen
- View user info and loyalty points
- Access order history, payment methods, and preferences
- Tap any tile for demo interaction feedback

---

## 🎯 Demo Data

**16 Coffee Products** pre-loaded with:
- Unique names and tasting profiles
- High-quality Unsplash image URLs
- Real pricing ($4.20–$8.40)
- Star ratings (4.5–4.9)
- Featured/non-featured status
- Full descriptions

**Categories:**
- Espresso (4 items)
- Latte (4 items)
- Cold Brew (4 items)
- Pastries (4 items)

---

## 🎨 Design Highlights

### Glassmorphism Components
Every interactive element uses a custom `_GlassContainer` with:
- Backdrop blur effect (σ = 12)
- Subtle gradient overlay (0.08–0.20 alpha)
- Soft border with 0.24 alpha stroke
- Shadow elevation for depth

### Responsive Breakpoints
- **Mobile** (< 600px): 2-column grid
- **Tablet** (600–1100px): 3-column grid
- **Desktop** (1100px+): 4-column grid

### Color Tokens
- Background: `#0F0F10` (almost black)
- Accent Gold: `#EFC980` (warm luxury)
- Text Primary: `Colors.white` with 0.95 alpha
- Text Secondary: `Colors.white` with 0.70–0.85 alpha
- Glass Fill: `Colors.white` with 0.08–0.20 alpha

---

## 📊 Performance

- **Lightweight**: Single-file architecture ~1800 lines of clean, documented Dart
- **Fast Load**: Shimmer placeholders prevent blank states
- **Smooth Scrolling**: Bouncing physics with optimized grid rendering
- **Memory Efficient**: Disposal of controllers and listeners

---

## 🔐 Code Quality

✅ **No external dependencies** – Pure Flutter Material 3  
✅ **Null safety** – Full null-safety compliance  
✅ **Type-safe** – Strong typing throughout  
✅ **Modular widgets** – Reusable, composable components  
✅ **Clean architecture** – Separation of concerns (UI, state, models)  
✅ **Well-documented** – Inline comments and clear naming conventions  

---

## 🚢 Deployment

### Web
```bash
flutter build web
# Output: build/web/
# Deploy to Vercel, Netlify, Firebase Hosting, or any static host
```

### iOS
```bash
flutter build ios
# Open with Xcode: open ios/Runner.xcworkspace
# Submit to App Store
```

### Android
```bash
flutter build apk
# or for Play Store:
flutter build appbundle
```

---

## 📈 Business Value

This app demonstrates:
- **Premium UI/UX Design** – Justifies high-ticket freelance rates ($5k–$15k+)
- **Full Feature Set** – E-commerce ready (search, filters, cart, checkout)
- **Cross-Platform** – One codebase for 6+ platforms
- **Scalability** – Architecture supports backend integration
- **Production Readiness** – No placeholder bugs, error handling, fallbacks

**Perfect for**: Portfolio showcase, client pitches, freelance proposals, or as a boilerplate for luxury brand apps.

---

## 🔮 Future Enhancements

- **Backend Integration** – Firebase/REST API for real products and orders
- **User Auth** – Sign up, login, saved preferences
- **Payment Gateway** – Stripe/Square integration
- **Real Favorites** – Persist to cloud storage
- **Order History** – Backend sync with real transactions
- **Push Notifications** – Order status updates
- **Dark/Light Theme** – Toggle system theme support

---

## 📄 License

This project is provided as-is for portfolio and commercial use. Feel free to customize and rebrand for client projects.

---

## 👤 Author

**Alex Odhiambo**  
Senior Flutter Developer | UI/UX Engineer  
📧 [alexodhiambo@gmail.com](mailto:alexodhiambo@gmail.com)  
🔗 [GitHub](https://github.com/yourusername)

---

## 🎬 Quick Demo

1. Run `flutter run -d web` to launch on web
2. Click through the Home tab to browse coffee
3. Tap a coffee card to view details
4. Add items to cart with the `+` button
5. Navigate to Orders to see your cart
6. Click Checkout for a demo order
7. Explore Favorites, Filters, and Search to test all features

---

## 📸 Screenshots

*[Add actual screenshots here]*
- Home Screen with glassmorphic cards
- Explore Screen in list view
- Orders (Cart) with quantity stepper
- Profile Screen with loyalty points

---

## 🤝 Contributing

This is a portfolio/client project. For modifications:
1. Fork the repo
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

## ❓ FAQ

**Q: Can I use this for my own coffee brand?**  
A: Yes! Customize the product data, colors, and branding in `lib/main.dart`.

**Q: Is this production-ready?**  
A: The UI/UX is production-ready. You'll need to integrate a backend for real products, payments, and orders.

**Q: Can I sell this to clients?**  
A: Yes, this is perfect as a boilerplate or starting point for luxury app projects.

**Q: How do I add real images?**  
A: Replace the Unsplash URLs in the `CoffeeItem` list with your own hosted images.

---

## 📞 Support

For questions, feature requests, or collaboration inquiries, reach out via GitHub Issues or email.

---

**Built with ☕ and Flutter** | Designed for excellence
