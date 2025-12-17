import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const BookStoreApp());
}

// 🎨 RANGLAR
class AppColors {
  static const Color primary = Color(0xFF8B6B4D);
  static const Color secondary = Color(0xFFD4B996);
  static const Color accent = Color(0xFFA67C52);
  static const Color background = Color(0xFFFAF5EF);
  static const Color card = Color(0xFFFFFBF5);
  static const Color textDark = Color(0xFF3A3229);
  static const Color textLight = Color(0xFF7A6E5F);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);

  // Gradient colors
  static List<Color> get primaryGradient => [primary, accent];
  static List<Color> get goldGradient => [
        Color(0xFFFFD700),
        Color(0xFFFFC400),
        Color(0xFFFFA000),
      ];
}

// 📚 KITOB MODELI
class Book {
  final String id;
  final String title;
  final String author;
  final String coverImage;
  final double rating;
  final int reviews;
  final String category;
  final double price;
  final String description;
  final int pages;
  final bool isAudio;
  final double audioDuration;
  final bool isFeatured;
  final bool isBestSeller;
  final double progress;
  bool isLiked;
  bool isInLibrary;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverImage,
    this.rating = 0.0,
    this.reviews = 0,
    required this.category,
    required this.price,
    required this.description,
    required this.pages,
    this.isAudio = false,
    this.audioDuration = 0.0,
    this.isFeatured = false,
    this.isBestSeller = false,
    this.progress = 0.0,
    this.isLiked = false,
    this.isInLibrary = false,
  });
}

// 👤 MUALLIF MODELI
class Author {
  final String id;
  final String name;
  final String avatar;
  final String bio;
  final int booksCount;
  int followers;
  final List<String> genres;
  bool isFollowing;

  Author({
    required this.id,
    required this.name,
    required this.avatar,
    required this.bio,
    required this.booksCount,
    required this.followers,
    required this.genres,
    this.isFollowing = false,
  });
}

// 📝 SHARX MODELI
class Review {
  final String id;
  final String userName;
  final String userAvatar;
  final double rating;
  final String comment;
  final DateTime date;
  int likes;
  bool isLiked;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
    this.likes = 0,
    this.isLiked = false,
  });
}

// 🧾 BO'LIM MODELI
class Chapter {
  final String id;
  final String title;
  final int pageStart;
  final int pageEnd;
  final Duration duration;
  bool isRead;

  Chapter({
    required this.id,
    required this.title,
    required this.pageStart,
    required this.pageEnd,
    required this.duration,
    this.isRead = false,
  });
}

// 🗃️ DUMMY MA'LUMOTLAR
class DummyData {
  static List<Book> books = [
    Book(
      id: '1',
      title: 'The Silent Echo',
      author: 'Elena Rodriguez',
      coverImage: 'https://avatars.mds.yandex.net/i?id=b9382785f2015930d5a93177bb20e4dd30456dd5-16115405-images-thumbs&n=13',
      rating: 4.5,
      reviews: 342,
      category: 'Badiiy asar',
      price: 12.99,
      description:
          'A profound exploration of memory and loss set in post-war Spain.',
      pages: 384,
      isBestSeller: true,
      progress: 0.3,
    ),
    Book(
      id: '2',
      title: 'Quantum Dreams',
      author: 'Marcus Chen',
      coverImage: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=400',
      rating: 4.8,
      reviews: 521,
      category: 'Science Fiction',
      price: 9.99,
      description: 
          'A thrilling journey through parallel universes.',
      pages: 456,
      isFeatured: true,
      progress: 0.0,
    ),
    Book(
      id: '3',
      title: 'Whispers in the Garden',
      author: 'Sarah Johnson',
      coverImage: 'https://images.unsplash.com/photo-1541963463532-d68292c34b19?w=400',
      rating: 4.2,
      reviews: 187,
      category: 'Romance',
      price: 7.99,
      description: 'A charming love story in an English country garden.',
      pages: 312,
      progress: 0.8,
    ),
    Book(
      id: '4',
      title: 'The Midnight Detective',
      author: 'Robert Blackwood',
      coverImage: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=400',
      rating: 4.6,
      reviews: 423,
      category: 'Crime',
      price: 11.99,
      description: 'Gritty noir thriller set in 1950s Los Angeles.',
      pages: 398,
      isAudio: true,
      audioDuration: 8.5,
      progress: 0.5,
    ),
    Book(
      id: '5',
      title: 'Dragons of Eldoria',
      author: 'Katherine Moon',
      coverImage: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=400',
      rating: 4.7,
      reviews: 654,
      category: 'Fantasy',
      price: 14.99,
      description: 'Epic fantasy adventure with ancient dragons.',
      pages: 512,
      isBestSeller: true,
      progress: 0.0,
    ),
    Book(
      id: '6',
      title: 'O`tgan kunlar',
      author: 'Abdulla Qodiriy',
      coverImage: 'https://avatars.mds.yandex.net/i?id=644c9890f865e8eecbf052f644a4eb4501cb2ba5-5670683-images-thumbs&n=13',
      rating: 4.9,
      reviews: 712,
      category: 'Roman',
      price: 16.99,
      description: 'Muxabbat va sadoqat haqida klassik asar.',
      pages: 389,
      isFeatured: true,
      progress: 0.0,
    ),
  ];

  static List<Author> authors = [
    Author(
      id: 'a1',
      name: 'Elena Rodriguez',
      avatar: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=200',
      bio: 'Award-winning novelist specializing in literary fiction.',
      booksCount: 8,
      followers: 12543,
      genres: ['Badiiy asar', 'Kutubxonalar'],
      isFollowing: true,
    ),
    Author(
      id: 'a2',
      name: 'Marcus Chen',
      avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      bio: 'Science fiction writer with background in quantum physics.',
      booksCount: 12,
      followers: 23456,
      genres: ['Science Fiction', 'Thriller'],
      isFollowing: false,
    ),
  ];

  static List<Review> reviews = [
    Review(
      id: 'r1',
      userName: 'Alex Turner',
      userAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
      rating: 5.0,
      comment: 'Absolutely breathtaking! Could not put it down.',
      date: DateTime.now().subtract(Duration(days: 2)),
      likes: 45,
    ),
    Review(
      id: 'r2',
      userName: 'Maria Garcia',
      userAvatar: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100',
      rating: 4.0,
      comment: 'Beautiful writing, though the pacing was slow in parts.',
      date: DateTime.now().subtract(Duration(days: 5)),
      likes: 23,
    ),
  ];

  static List<Chapter> chapters = [
    Chapter(
      id: 'c1',
      title: 'The Beginning',
      pageStart: 1,
      pageEnd: 24,
      duration: Duration(minutes: 45),
      isRead: true,
    ),
    Chapter(
      id: 'c2',
      title: 'Memories Surface',
      pageStart: 25,
      pageEnd: 48,
      duration: Duration(minutes: 52),
      isRead: true,
    ),
    Chapter(
      id: 'c3',
      title: 'Unveiling Truths',
      pageStart: 49,
      pageEnd: 72,
      duration: Duration(minutes: 48),
      isRead: false,
    ),
  ];
}

// 🎯 ASOSIY APP
class BookStoreApp extends StatelessWidget {
  const BookStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookNook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          background: AppColors.background,
          surface: AppColors.card,
        ),
        fontFamily: 'Poppins',
      ),
      home: const SplashScreen(),
    );
  }
}

// 🌟 SPLASH SCREEN
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.menu_book_rounded,
                  size: 70,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                'Kutubxona',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  fontFamily: 'PlayfairDisplay',
                  letterSpacing: 2,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Sening kitob do\'sting',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withOpacity(0.9),
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔐 LOGIN SCREEN
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 204, 97, 55).withOpacity(0.9),
              const Color.fromARGB(255, 211, 176, 219),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const SizedBox(height: 80),
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(255, 51, 202, 40)
                            .withOpacity(0.3),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.book,
                    size: 50,
                    color: const Color.fromARGB(255, 67, 105, 210),
                  ),
                ),
                const SizedBox(height: 130),
                Text(
                  'Xush kelibsiz!',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bizning kutubxonamizga xush kelibsiz!',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 40),
                _buildTextField(
                  controller: _emailController,
                  label: 'Email',
                  icon: Icons.email_rounded,
                  isPassword: false,
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  controller: _passwordController,
                  label: 'Parol',
                  icon: Icons.lock_rounded,
                  isPassword: true,
                  showPassword: _showPassword,
                  onTogglePassword: () {
                    setState(() {
                      _showPassword = !_showPassword;
                    });
                  },
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 22, 202, 22),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 5,
                      shadowColor: const Color.fromARGB(255, 41, 195, 24)
                          .withOpacity(0.4),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Kirish',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w600),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SignupScreen()),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "Akkauntingiz yo`qmi? ",
                      style: TextStyle(
                          color: const Color.fromARGB(255, 39, 31, 33)),
                      children: [
                        TextSpan(
                          text: 'Kirish',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 214, 14, 48),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    bool showPassword = false,
    VoidCallback? onTogglePassword,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !showPassword,
        style: TextStyle(color: AppColors.textDark),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: AppColors.textLight),
          prefixIcon: Icon(icon, color: AppColors.primary),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    showPassword ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.primary,
                  ),
                  onPressed: onTogglePassword,
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  void _login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showSnackBar('iltimos, barcha maydonlarni to\'ldiring');
      return;
    }

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isLoading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

// 📝 SIGNUP SCREEN
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 46, 25, 207),
              const Color.fromARGB(255, 19, 159, 187).withOpacity(0.5),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Text(
                'Akkaunt Yaratish',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: const Color.fromARGB(255, 217, 208, 44),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Bizning kutubxonamizga qo\'shiling!',
                style:
                    TextStyle(color: const Color.fromARGB(255, 34, 198, 124)),
              ),
              const SizedBox(height: 40),
              _buildTextField(
                  _nameController, 'Isim Familya', Icons.person_rounded),
              const SizedBox(height: 20),
              _buildTextField(_emailController, 'Email', Icons.email_rounded),
              const SizedBox(height: 20),
              _buildTextField(_passwordController, 'Parol', Icons.lock_rounded,
                  isPassword: true),
              const SizedBox(height: 20),
              _buildTextField(_confirmController, 'Parolni qaytadan kiriting',
                  Icons.lock_rounded,
                  isPassword: true),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _signup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 58, 208, 35),
                    foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Akkaunt Yaratish',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData icon,
      {bool isPassword = false}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 251, 40, 40),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  void _signup() async {
    if (_passwordController.text != _confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isLoading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }
}

// 🏠 HOME SCREEN
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeContent(),
    const SearchScreen(),
    const LibraryScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _screens[_currentIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: const Color.fromARGB(255, 231, 117, 10),
        unselectedItemColor: AppColors.textLight,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            activeIcon: Icon(Icons.home_filled),
            label: 'Uyim',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            activeIcon: Icon(Icons.search),
            label: 'Qidirish',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books_rounded),
            activeIcon: Icon(Icons.library_books),
            label: 'Kutubxona',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// 🏠 HOME CONTENT
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final bestSellers = DummyData.books.where((b) => b.isBestSeller).toList();
    final featuredBooks = DummyData.books.where((b) => b.isFeatured).toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: AppColors.background,
          expandedHeight: 200,
          floating: true,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Hush kelibsiz,',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textLight,
                    ),
                  ),
                  Text(
                    'Kitobxon! 📚',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.primaryGradient,
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverToBoxAdapter(
            child: _buildSearchBar(context),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverToBoxAdapter(
            child: _buildSectionHeader('Ko`p sotilganlar', () {}),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.only(left: 20, top: 10, bottom: 30),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final book = bestSellers[index];
                return Container(
                  width: 160,
                  margin: const EdgeInsets.only(right: 15),
                  child: BookCard(book: book),
                );
              },
              childCount: bestSellers.length,
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverToBoxAdapter(
            child: _buildSectionHeader('Eng yaxshi kitoblar', () {}),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 0.7,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final book = featuredBooks[index];
                return BookCard(book: book, isGrid: true);
              },
              childCount: featuredBooks.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SearchScreen()),
        );
      },
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Icon(Icons.search_rounded, color: AppColors.primary),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                'Kitob qidirish uchun bosing...',
                style: TextStyle(color: AppColors.textLight),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 228, 68, 15).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '⌘F',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(
            'Barchasini ko`rish',
            style: TextStyle(
              color: const Color.fromARGB(255, 129, 196, 20),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// 📖 BOOK CARD WIDGET
class BookCard extends StatelessWidget {
  final Book book;
  final bool isGrid;
  final VoidCallback? onTap;

  const BookCard({
    super.key,
    required this.book,
    this.isGrid = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailScreen(book: book),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: isGrid ? _buildGridCard(context) : _buildHorizontalCard(context),
      ),
    );
  }

  Widget _buildHorizontalCard(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: Container(
            height: 180,
            width: double.infinity,
            child: book.coverImage.isNotEmpty 
                ? Image.network(
                    book.coverImage,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildPlaceholder();
                    },
                  )
                : _buildPlaceholder(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                book.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                book.author,
                style: TextStyle(
                  color: AppColors.textLight,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.star_rounded, color: Colors.amber[700], size: 18),
                  const SizedBox(width: 5),
                  Text(
                    book.rating.toStringAsFixed(1),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '(${book.reviews})',
                    style: TextStyle(color: AppColors.textLight, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGridCard(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: book.coverImage.isNotEmpty
                ? Image.network(
                    book.coverImage,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildPlaceholder();
                    },
                  )
                : _buildPlaceholder(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                book.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: AppColors.textDark,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                book.author,
                style: TextStyle(
                  color: AppColors.textLight,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star_rounded,
                          color: Colors.amber[700], size: 18),
                      const SizedBox(width: 5),
                      Text(
                        book.rating.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  Text(
                    '\$${book.price}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.2),
            AppColors.secondary.withOpacity(0.3),
          ],
        ),
      ),
      
    );
  }
}

// 🔍 SEARCH SCREEN
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Book> _searchResults = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextField(
            controller: _controller,
            onChanged: (value) {
              setState(() {
                _searchResults = DummyData.books
                    .where((book) =>
                        book.title.toLowerCase().contains(value.toLowerCase()))
                    .toList();
              });
            },
            decoration: InputDecoration(
              hintText: 'Search books...',
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search_rounded, color: AppColors.primary),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.clear_rounded, color: AppColors.primary),
                      onPressed: () {
                        _controller.clear();
                        setState(() => _searchResults.clear());
                      },
                    )
                  : null,
            ),
          ),
        ),
      ),
      body: _controller.text.isEmpty
          ? _buildRecentSearches()
          : _searchResults.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search_off_rounded,
                        size: 80,
                        color: AppColors.textLight.withOpacity(0.5),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'No results found',
                        style: TextStyle(
                          color: AppColors.textDark,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: _searchResults.length,
                  itemBuilder: (context, index) {
                    return BookCard(book: _searchResults[index], isGrid: true);
                  },
                ),
    );
  }

  Widget _buildRecentSearches() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Searches',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: ['Badiiy asar', 'Ilm-fan', 'Romantik', 'Fantastik', 'Detektiv']
                .map((query) {
              return ActionChip(
                label: Text(query),
                onPressed: () {
                  _controller.text = query;
                  setState(() {
                    _searchResults = DummyData.books
                        .where((book) => book.title
                            .toLowerCase()
                            .contains(query.toLowerCase()))
                        .toList();
                  });
                },
                backgroundColor: AppColors.primary.withOpacity(0.1),
                labelStyle: TextStyle(color: AppColors.primary),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// 📚 LIBRARY SCREEN
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  _LibraryScreenState createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  @override
  Widget build(BuildContext context) {
    final libraryBooks = DummyData.books.where((b) => b.isInLibrary).toList();
    final likedBooks = DummyData.books.where((b) => b.isLiked).toList();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mening Kutubxonam'),
          bottom: TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textLight,
            tabs: const [
              Tab(text: 'Hammasi'),
              Tab(text: 'O`qish'),
              Tab(text: 'Yoqtirganlarim'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildBookList(libraryBooks),
            _buildBookList(DummyData.books
                .where((b) => b.progress > 0 && b.progress < 1)
                .toList()),
            _buildBookList(likedBooks),
          ],
        ),
      ),
    );
  }

  Widget _buildBookList(List<Book> books) {
    return books.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.library_books_rounded,
                  size: 80,
                  color: AppColors.textLight.withOpacity(0.5),
                ),
                const SizedBox(height: 20),
                Text(
                  'Kutubxonada kitob yo\'q',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),
                  leading: Container(
                    width: 60,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: book.coverImage.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              book.coverImage,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.menu_book_rounded,
                              color: AppColors.primary,
                            ),
                          ),
                  ),
                  title: Text(
                    book.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  subtitle: Text(book.author),
                  trailing: IconButton(
                    icon: Icon(
                      book.isLiked
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: book.isLiked ? Colors.red : AppColors.textLight,
                    ),
                    onPressed: () {
                      setState(() {
                        book.isLiked = !book.isLiked;
                      });
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => BookDetailScreen(book: book)),
                    );
                  },
                ),
              );
            },
          );
  }
}

// 👤 PROFILE SCREEN
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: AppColors.primaryGradient,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.network(
                            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200',
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Boltayev Quvonchbek',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Premium a\'zo',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Column(
                children: [
                  _buildStatsCard(),
                  const SizedBox(height: 20),
                  _buildMenuItem('O`qish tarixi', Icons.history_rounded),
                  _buildMenuItem('Mening kutubxonam', Icons.library_books_rounded),
                  _buildMenuItem('Sozlamalar', Icons.settings_rounded),
                  _buildMenuItem('Yordam', Icons.help_rounded),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _showLogoutDialog(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.withOpacity(0.1),
                        foregroundColor: Colors.red,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      icon: const Icon(Icons.logout_rounded),
                      label: const Text('Chiqish'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('45', 'O`qigan kitoblar', Icons.menu_book_rounded),
          _buildStatItem('72h', 'O`igan vaqti', Icons.timer_rounded),
          _buildStatItem('28 kun', 'Obunachi', Icons.people_rounded),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            color: AppColors.textLight,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios_rounded,
            size: 16, color: AppColors.textLight),
        onTap: () {},
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

// 📖 BOOK DETAIL SCREEN
class BookDetailScreen extends StatefulWidget {
  final Book book;

  const BookDetailScreen({super.key, required this.book});

  @override
  _BookDetailScreenState createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  bool _isLiked = false;
  bool _isInLibrary = false;
  bool _isDescriptionExpanded = false;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.book.isLiked;
    _isInLibrary = widget.book.isInLibrary;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primary.withOpacity(0.8),
                      AppColors.background,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Center(
                    child: Container(
                      width: 200,
                      height: 280,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: widget.book.coverImage.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.network(
                                widget.book.coverImage,
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return _buildPlaceholderIcon();
                                },
                              ),
                            )
                          : _buildPlaceholderIcon(),
                    ),
                  ),
                ),
              ),
            ),
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(Icons.arrow_back_rounded),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Icon(
                    _isLiked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: _isLiked ? Colors.red : AppColors.textDark,
                  ),
                ),
                onPressed: () {
                  setState(() => _isLiked = !_isLiked);
                  widget.book.isLiked = _isLiked;
                },
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(25),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.book.title,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'by ${widget.book.author}',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.textLight,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(Icons.star_rounded,
                          color: Colors.amber[700], size: 28),
                      const SizedBox(width: 10),
                      Text(
                        widget.book.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '(${widget.book.reviews} reviews)',
                        style: TextStyle(color: AppColors.textLight),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          widget.book.category,
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'Ta\'rif',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.book.description,
                    maxLines: _isDescriptionExpanded ? 100 : 4,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textDark,
                      height: 1.6,
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(
                        () => _isDescriptionExpanded = !_isDescriptionExpanded),
                    child: Text(
                      _isDescriptionExpanded ? 'ozroq ko`rinishi' : 'barchasini o`qish',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if (widget.book.isAudio) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        AudioPlayerScreen(book: widget.book)),
                              );
                            } else {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        ReadingScreen(book: widget.book)),
                              );
                            }
                          },
                          icon: Icon(
                            widget.book.isAudio
                                ? Icons.headphones_rounded
                                : Icons.menu_book_rounded,
                            size: 24,
                          ),
                          label: Text(
                              widget.book.isAudio ? 'Hozir eshitish' : 'Hozir o`qish'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _addToCart(),
                          icon:
                              const Icon(Icons.shopping_cart_rounded, size: 24),
                          label: Text(
                            '\$${widget.book.price}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                              side: BorderSide(color: AppColors.primary),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Text(
                    'Kommentariyalar',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ...DummyData.reviews
                      .map((review) => _buildReviewCard(review))
                      .toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderIcon() {
    return Center(
      
    );
  }

  Widget _buildReviewCard(Review review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: review.userAvatar.isNotEmpty
                      ? Image.network(
                          review.userAvatar,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppColors.primary.withOpacity(0.1),
                              child: Icon(Icons.person_rounded,
                                  color: AppColors.primary),
                            );
                          },
                        )
                      : Container(
                          color: AppColors.primary.withOpacity(0.1),
                          child: Icon(Icons.person_rounded,
                              color: AppColors.primary),
                        ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      '2 kun oldin',
                      style: TextStyle(
                        color: AppColors.textLight,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Icon(Icons.star_rounded, color: Colors.amber[700], size: 18),
                  const SizedBox(width: 5),
                  Text(
                    review.rating.toStringAsFixed(1),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            review.comment,
            style: TextStyle(
              color: AppColors.textDark,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              IconButton(
                icon: Icon(
                  review.isLiked
                      ? Icons.thumb_up_rounded
                      : Icons.thumb_up_outlined,
                  color:
                      review.isLiked ? AppColors.primary : AppColors.textLight,
                ),
                onPressed: () {
                  setState(() {
                    review.isLiked = !review.isLiked;
                    review.likes += review.isLiked ? 1 : -1;
                  });
                },
              ),
              Text('${review.likes}'),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Javob berish',
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _addToCart() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Qo\'shildi "${widget.book.title}" savatga'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

// 📖 READING SCREEN
class ReadingScreen extends StatefulWidget {
  final Book book;

  const ReadingScreen({super.key, required this.book});

  @override
  _ReadingScreenState createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  double _fontSize = 16;
  int _currentPage = 1;
  final int _totalPages = 384;
  bool _showControls = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          GestureDetector(
            onTap: () => setState(() => _showControls = !_showControls),
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 20,
                left: 25,
                right: 25,
                bottom: 100,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chapter $_currentPage',
                      style: TextStyle(
                        color: AppColors.textLight,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _generateSampleText(),
                      style: TextStyle(
                        fontSize: _fontSize,
                        color: AppColors.textDark,
                        height: 1.8,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_showControls) ...[
            Positioned(
              top: MediaQuery.of(context).padding.top,
              left: 0,
              right: 0,
              child: Container(
                height: 70,
                color: Colors.white.withOpacity(0.95),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.arrow_back_rounded),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    Text(
                      '${(_currentPage / _totalPages * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.more_vert_rounded),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.white.withOpacity(0.95),
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).padding.bottom + 20,
                  top: 20,
                  left: 25,
                  right: 25,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: _currentPage.toDouble(),
                            min: 1,
                            max: _totalPages.toDouble(),
                            onChanged: (value) =>
                                setState(() => _currentPage = value.round()),
                            activeColor: AppColors.primary,
                            inactiveColor: AppColors.background,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          '$_currentPage/$_totalPages',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () => setState(() =>
                              _fontSize = _fontSize > 12 ? _fontSize - 2 : 12),
                          icon: Icon(Icons.text_decrease_rounded,
                              color: AppColors.primary),
                        ),
                        IconButton(
                          onPressed: () => setState(() =>
                              _fontSize = _fontSize < 24 ? _fontSize + 2 : 24),
                          icon: Icon(Icons.text_increase_rounded,
                              color: AppColors.primary),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.bookmark_border_rounded,
                              color: AppColors.primary),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.nightlight_round,
                              color: AppColors.primary),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.format_align_left_rounded,
                              color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _generateSampleText() {
    return '''1264-inchi hijriy, dalv oyining o‘n yettinchisi, qishki kunlarning biri, quyosh botqan, 
tevarakdan shom azoni eshitiladir... 
Darbozasi sharqi-janubiyga qaratib qurilg‘an bu dong‘dor saroyni Toshkand, 
Samarqand va Buxoro savdogarlari egallaganlar, saroydagi bir-ikki hujrani istisno qilish 
bilan boshqalari musofirlar ila to‘la. Saroy ahli kunduzgi ish kuchlaridan bo‘shab 
hujralariga qaytqanlar, ko‘b hujralar kechlik osh pishirish ila mashg‘ul, shuning uchun 
kunduzgiga qarag‘anda saroy jonliq: kishilarning shaqillashib so‘zlashishlari, xoxolab 
kulishishlari saroyni ko‘kka ko‘targudek. 
Saroyning to‘rida boshqalarg‘a qarag‘anda ko‘rkamrak bir hujra, anovi hujralarga 
kiygiz to‘shalgani holda bu hujrada qip-qizil gilam, uttalarda bo‘z ko‘rpalar ko‘rilgan 
bo‘lsa, munda ipak va adras ko‘rpalar, narigilarda qora charog‘ sasig‘anda, bu hujrada 
sham’ yona-dir, o‘zga hujralarda yengil tabi’atlik, serchaqchaq kishi-lar bo‘lg‘anida bu 
hujraning egasi boshqacha yaratilishda. 
Og‘ir tabi’atlik, ulug‘ g‘avdalik, ko‘rkam va oq yuzlik, kelishgan, qora ko‘zlik, 
mutanosib qora qoshliq va endigina murti sabz urgan bir yigit. Bas, bu hujra bino va 
jihoz yog‘idan, ham ega jihatidan diqqatni o‘ziga jalb etarlik edi. Qandog‘dir bir xayol ichida o‘lturg‘uchi bu yigit Toshkandning mashhur a’yonlaridan bo‘lg‘an Yusufbek 
hojining o‘g‘li — Otabek. 
Saroy darbozasidan ikki kishi kelib kirgach, ulardan biravi darboza yonidag‘i 
kimdandir so‘radi: 
— Otabek shu saroyga tushkanmi? 
Bizga tanish hujra ko‘rsatilishi bilan ular shu tomonga qarab yurdilar. Bu ikki kishining 
bittasi gavdaga kichik, yuzga to‘la, ozroqqina soqol-murtlik, yigirma besh yoshlar 
chamaliq bir yigit bo‘lib, Marg‘ilonning boylaridan Ziyo shohichi deganning Rahmat otliq 
o‘g‘lidir, ikkinchisi: uzun bo‘ylik, qora cho‘tir yuzlik, chag‘ir ko‘zlik, chuvoq soqol, o‘ttuz 
besh yoshlarda bo‘lg‘an ko‘rimsiz bir kishi edi. Bu yigit yaxshig‘ina davlatmand bo‘lsa 
ham, lekin shuhrati nima uchundir boyligi bilan bo‘lmay, «Homid xotinboz» deb 
shuhratlangan, kishilar Homid orqasidan so‘zlashkanda uning otig‘a taqilg‘an laqabni 
qo‘shib aytmasalar, yolg‘iz «Homidboy» deyish ila uni tanita olmaydirlar. Homidning 
Otabek bilan  tanishlig‘i  bo‘lmasa  ham  Rahmatka yaqin qarindosh— Ziyo shohichining 
qaynisi, Rahmatning tog‘asi. 
Ular hujraga kelib kirdilar. Otabek kelguchilarni ulug‘lab qarshiladi. 
— Bizni kechirasiz, bek aka, — deb Rahmat uzr aytdi, — vaqtsiz kelib sizni 
tinchsizladik. 
Otabek ularga yuqoridan joy ko‘rsatar ekan, yoqim-liq bir vaziyatda: 
— Tinchsizlamadingizlar, bil’aks quvontirdingiz-lar,— dedi, — shahringizga birinchi 
martaba kelishim bo‘l-g‘ani uchun tanishsizliq, yolg‘izliq meni juda zeriktirgan edi. 
Shu orada hujraga bir chol kirib ul ham mehmonlar bilan so‘rashib chiqdi. Bu chol 
Hasanali otliq bo‘lib, oltmish yoshlar chamasida, cho‘ziq yuzlik, do‘nggiroq peshonalik, 
sariqqa moyil, to‘garak qora ko‘zlik, oppoq uzun soqollik edi. Soqolining oqlig‘iga 
qaramasdan uning qaddida keksalik alomatlari sezilmas va tusida ham uncha o‘zgarish 
yo‘q edi. 
Otabek mehmonlarni tanchaga o‘tquzib, fotihadan so‘ng Hasanalidan so‘radi: 
— Tuzukmisiz, ota? 
— Xudoga shukur, — dedi Hasanali, — boyag‘idan bir oz yengilladim. Mazmuni is 
tekkan ekan. 
— Ba’zi yumushlar buyursam... 
— Buyuringiz, o‘g‘lim. 
— Rahmat, ota, bo‘lmasa bizga choy qaynatib bersangiz-chi. 
— Xo‘b, begim. 
Hasanali chiqdi. Rahmat Otabek bilan yana bir qaytib sog‘liq so‘rashqandan keyin 
so‘radi: 
— Bu kishi kimingiz bo‘ladir, bek aka? 
Otabek Rahmatning savoliga javob bermay eshikka qaradi. Hasanalini hujradan 
uzoqlatib so‘ngra javob berdi: 
— Qulimiz. 
Bu so‘zdan nima uchundir Homid ajablangan edi. 
— Qulingiz? 
— Shundog‘. 
Hasanalini bolaliq vaqtida Erondan kishi o‘g‘irlab kelguchi bir turkman qo‘lidan 
Otabekning bobosi o‘n besh tillo barobariga sotib olgan edi. Hasanalining Otabeklar 
oilasida qulliqda bo‘lg‘anig‘a elli yillar chamasi zamon o‘tib, endi Otabeklar oilasining chin 
bir a’zosi bo‘lib ketkan. Xo‘jasi Yusufbek hojiga, ayniqsa, xo‘jazodasi Otabekka itoat va 
ixlosi tom bo‘lib, buning evaziga ulardan ham ishonch va hurmat ko‘rar edi. Hasanali 
o‘ttuz yoshliq vaqtida sotib olg‘an bir cho‘riga uylantirilgan bo‘lsa ham, ammo o‘g‘il-qizlari bo‘lmag‘an, bo‘lsalar ham yoshliqda o‘lib ketkanlar. Shuning uchun bo‘lsa kerak, 
Otabekka ixlos qo‘yib, unga o‘z bolasi kabi qarar: «O‘lganimdan keyin ruhimga bir 
kalima qur’on o‘qusa, bir vaqtlar Hasanali ota ham bor edi deb yodlasa, menga shunisi 
kifoya» deb qaror bergan va hozirdan boshlab Otabekka bu to‘g‘rida sipo-rishlar berib, 
undan samimiy va’dalar olib yurg‘uchi oq ko‘ngil bir qul edi. 
Hasanali ustida bo‘lg‘an haligi gapdan keyin Rahmat so‘radi: 
— Toshkanddan nimalar keltirdingiz, bek aka? 
— Arzimagan narsalar: gazmol, qalapoy afzali va bir oz qozon. 
— Marg‘ilonda gazmol bilan qalapoy afzalining bozori chaqqon, — dedi Homid. 
Otabek miqrozi bilan sham’ so‘xtasini kesib tuzatdi. Orada yotsirashka o‘xshash bir 
hol bor, nima uchundir bir so‘zlab ikki to‘xtar edilar. Bu o‘ng‘aysiz holatdan chiqish va, 
so‘zg‘a ulab yuborish uchun Rahmat tirishkandek ko‘rinar edi. 
— Marg‘ilonni qanday topdingiz, bek aka, xushlandingizmi, yo?.. 
Bu savolning javobiga Otabek ikkilangandek va o‘ng‘aysizlang‘andek bo‘ldi. 
— Nima desam ekan... Marg‘ilonni har holda... xush ko‘rdim, Marg‘ilon 
Turkistonimizning to‘qug‘uchiliq hunarida birinchi shahridir. 
Ikkilanib berilgan bu javobdan Homid bilan Rahmat bir-birlariga qarashib oldilar. 
Otabek bu holatni sezdi va o‘zining so‘zini kulgulikka olib izoh berdi: 
— Kelgan kunimdan Marg‘iloning‘izni xushlamay boshlag‘an edim. Chunki tanishlarim 
yo‘q, musofirchilik bilinib qolayozg‘an edi. Endi bu soatdan boshlab Marg‘ilondan 
roziman, negaki, yo‘qlab kelguchi sizning kabi qadrdonlar ham bo‘lur ekan. 
— Kechiringiz, bek aka, — dedi Rahmat, — men sizning Marg‘ilon kelganingizni bu 
kun otamdan eshit-dim. Yo‘qsa, albatta sizni zeriktirmas edim. 
— Aniqmi? 
— To‘g‘ri gap, — dedi Rahmat, — otam Toshkand borg‘anlarida to‘p-to‘g‘ri sizning 
eshikingizga tushsinlar-da, siz saroyga tushing. Bu taraf bilan sizdan o‘pkani biz qilsaq 
arziydir. 
— Haqqingiz bor, — dedi Otabek, — ammo bi-rinchidan, sizning havlingizni so‘rog‘lab 
topish menga qiyinroq ko‘rindi, undan so‘ng molimizni ortg‘an tuyakashlar shu saroyg‘a 
tayinlang‘an edilar. 
— Har holda bu uzr emas. 
Hasanali dasturxon yozib qumg‘on kirgizdi. Odatiy takalluflar bilan dasturxon va 
choyga qaraldi. Homid nonni shinniga bulg‘ar ekan so‘radi: 
— Yoshingiz nechada, bek? 
Otabekning labi qimirlamasdan choy quyib o‘tirgan Hasanali javob berdi: 
— Bekka xudo umr bersa, bu yil hamduna bo‘lsa to‘ppa-to‘g‘ri yigirma to‘rt yoshga 
qadam qo‘yadilar. 
— Yigirma  to‘rt  yoshga  kirdimmi,  ota? — dedi  bek. — Chindan ham necha yoshga 
kirganimni o‘zim bilmayman. 
— Yigirma to‘rt yoshga kirdingiz, bek. 
Homid tag‘in so‘radi. 
— Uylanganmisiz? 
— Yo‘q. 
Hasanali Otabekning yolg‘iz «yo‘q» bilan to‘xtashiga qanoatlanmadi va bu to‘g‘rida o‘z 
tomonidan izohlar berishni lozim ko‘rdi: 
— Bek uchun bir necha joylarga qiz aytdirmak istalingan bo‘lsa ham, — dedi, — avval 
taqdir bitmaganlik, undan keyin bekning uylanishka bo‘lg‘an qarshiliq-laridan bu 
kungacha to‘y qilolmay kelamiz. Ulug‘ xo‘ja-mizning qat’iy niyatlari bu safardan 
qaytg‘ach bekni uylandirishdir.''';
  }
}

// 🎧 AUDIO PLAYER SCREEN
class AudioPlayerScreen extends StatefulWidget {
  final Book book;

  const AudioPlayerScreen({super.key, required this.book});

  @override
  _AudioPlayerScreenState createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  bool _isPlaying = false;
  double _currentPosition = 0.3;
  double _volume = 0.7;
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_rounded),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'Oynatish',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Icon(
                        _isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: _isLiked ? Colors.red : AppColors.textDark,
                      ),
                    ),
                    onPressed: () => setState(() => _isLiked = !_isLiked),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 250,
                    height: 350,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: widget.book.coverImage.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.network(
                              widget.book.coverImage,
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.white,
                                  child: Icon(
                                    Icons.headphones_rounded,
                                    size: 120,
                                    color: AppColors.primary,
                                  ),
                                );
                              },
                            ),
                          )
                        : Container(
                            color: Colors.white,
                            child: Icon(
                              Icons.headphones_rounded,
                              size: 120,
                              color: AppColors.primary,
                            ),
                          ),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    widget.book.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.book.author,
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.textLight,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        Slider(
                          value: _currentPosition,
                          onChanged: (value) =>
                              setState(() => _currentPosition = value),
                          activeColor: AppColors.primary,
                          inactiveColor: AppColors.background,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('12:30',
                                style: TextStyle(color: AppColors.textLight)),
                            Text('45:20',
                                style: TextStyle(color: AppColors.textLight)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          icon: Icon(Icons.skip_previous_rounded, size: 32),
                          color: AppColors.primary,
                          onPressed: () {},
                        ),
                        GestureDetector(
                          onTap: () => setState(() => _isPlaying = !_isPlaying),
                          child: Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: AppColors.primaryGradient,
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.4),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Icon(
                              _isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.skip_next_rounded, size: 32),
                          color: AppColors.primary,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Row(
                      children: [
                        Icon(Icons.volume_down_rounded,
                            color: AppColors.primary),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Slider(
                            value: _volume,
                            onChanged: (value) =>
                                setState(() => _volume = value),
                            activeColor: AppColors.primary,
                            inactiveColor: AppColors.background,
                          ),
                        ),
                        Icon(Icons.volume_up_rounded, color: AppColors.primary),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}