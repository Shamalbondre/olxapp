import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const CampusKartApp());
}

class CampusKartApp extends StatelessWidget {
  const CampusKartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusKart',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6A5AE0)),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

//////////////////////////////////////////////////////////////
// LOGIN PAGE (STRICTLY UNTOUCHED)
//////////////////////////////////////////////////////////////

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool obscurePassword = true;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void loginUser() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showMessage("Enter email and password");
    } else {
      showMessage("Logging in ${emailController.text}");
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }

  void forgotPassword() {
    if (emailController.text.isEmpty) {
      showMessage("Enter your email first");
    } else {
      showMessage("Reset link sent");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/campus_bg.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6A5AE0).withOpacity(0.65),
                  const Color(0xFFF8BBD0).withOpacity(0.35),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 80),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(
                    'assets/images/cummins_logo.png',
                    height: 50,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "CampusKart",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const Text(
                  "Buy & Sell Within Campus",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Text("Welcome Back",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey[900])),
                            Text("Login to your account", style: TextStyle(color: Colors.grey[600])),
                            const SizedBox(height: 20),
                            TextField(
                              controller: emailController,
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.email),
                                hintText: "Email",
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.9),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            TextField(
                              controller: passwordController,
                              obscureText: obscurePassword,
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock),
                                suffixIcon: IconButton(
                                  icon: Icon(obscurePassword ? Icons.visibility : Icons.visibility_off),
                                  onPressed: () {
                                    setState(() {
                                      obscurePassword = !obscurePassword;
                                    });
                                  },
                                ),
                                hintText: "Password",
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.9),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                onTap: forgotPassword,
                                child: const Text(
                                  "Forgot Password?",
                                  style: TextStyle(color: Colors.redAccent),
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF5A4FCF),
                                    Color(0xFFE57373),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                onPressed: loginUser,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                ),
                                child: const Text("Login", style: TextStyle(color: Colors.white)),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text("Don't have an account? "),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (_) => const RegisterPage()),
                                    );
                                  },
                                  child: const Text(
                                    "Register",
                                    style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// REGISTER PAGE (STRICTLY UNTOUCHED)
//////////////////////////////////////////////////////////////

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final branch = TextEditingController();
  final roll = TextEditingController();
  final pass = TextEditingController();
  final confirm = TextEditingController();

  bool agree = false;
  bool obscurePass = true;
  bool obscureConfirm = true;

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void register() {
    if (name.text.isEmpty) {
      showMsg("Enter Name");
    } else if (email.text.isEmpty) {
      showMsg("Enter Email");
    } else if (phone.text.isEmpty) {
      showMsg("Enter Phone");
    } else if (roll.text.isEmpty) {
      showMsg("Enter Roll No");
    } else if (pass.text.isEmpty) {
      showMsg("Enter Password");
    } else if (confirm.text.isEmpty) {
      showMsg("Confirm Password");
    } else if (pass.text != confirm.text) {
      showMsg("Passwords do not match");
    } else if (!agree) {
      showMsg("Accept Terms & Conditions");
    } else {
      showMsg("Registered Successfully 🎉");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/campus_bg.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF6A5AE0).withOpacity(0.65),
                  const Color(0xFFF8BBD0).withOpacity(0.35),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 60),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Image.asset(
                    'assets/images/cummins_logo.png',
                    height: 50,
                  ),
                ),
                const SizedBox(height: 12),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Text("Create Account",
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey[900])),
                            const SizedBox(height: 20),
                            buildField(name, "Name", Icons.person),
                            buildField(email, "Email", Icons.email),
                            buildField(phone, "Phone", Icons.phone),
                            buildField(roll, "Roll No", Icons.confirmation_number),
                            buildField(pass, "Create Password", Icons.lock, isPassword: true, obscure: obscurePass, toggle: () {
                              setState(() {
                                obscurePass = !obscurePass;
                              });
                            }),
                            buildField(confirm, "Confirm Password", Icons.lock,
                                isPassword: true, obscure: obscureConfirm, toggle: () {
                                  setState(() {
                                    obscureConfirm = !obscureConfirm;
                                  });
                                }),
                            Row(
                              children: [
                                Checkbox(
                                  value: agree,
                                  onChanged: (v) {
                                    setState(() {
                                      agree = v ?? false;
                                    });
                                  },
                                ),
                                const Text(
                                  "Accept Terms & Conditions",
                                  style: TextStyle(color: Colors.black87),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF5A4FCF),
                                    Color(0xFFE57373),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ElevatedButton(
                                onPressed: register,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                ),
                                child: const Text("Register", style: TextStyle(color: Colors.white)),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text("Already have an account? "),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Text(
                                    "Login",
                                    style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildField(TextEditingController c, String hint, IconData icon,
      {bool isPassword = false, bool obscure = false, VoidCallback? toggle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        obscureText: isPassword ? obscure : false,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon),
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              obscure ? Icons.visibility : Icons.visibility_off,
            ),
            onPressed: toggle,
          )
              : null,
          filled: true,
          fillColor: Colors.white.withOpacity(0.9),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// HOME PAGE (UPDATED TO INCLUDE ITEM LIST)
//////////////////////////////////////////////////////////////

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Global list to hold items for simplicity in this demo.
  // In a real app, you'd use a state management solution (Provider, Bloc, etc.)
  static List<ItemModel> allItems = [
    // Pre-adding a few items for demo purposes
    ItemModel(
      title: 'Old Textbook',
      description: 'Used but in good condition. Introduction to C++ Programming.',
      price: '₹250',
      sellerName: 'Janice Fernandes',
      category: 'Books',
      // Placeholder for asset image or use File for picked image
      // For this static list, we'll assume these are asset images
      // You might need a way to distinguish them. For simplicity,
      // this static data won't display images unless you have asset paths.
    ),
    ItemModel(
      title: 'HP Laptop',
      description: 'Barely used laptop, good for students. I5 8GB RAM, 256GB SSD.',
      price: '₹28,000',
      sellerName: 'Anita Gupta',
      category: 'Electronics',
    ),
  ];

  void _addItemToList(ItemModel newItem) {
    setState(() {
      allItems.add(newItem);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A5AE0),
              Color(0xFFF8BBD0),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset('assets/images/cummins_logo.png', height: 40),
                    ),
                    const SizedBox(width: 15),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Cummins College of Engineering",
                            style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "for Women, Nagpur",
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "CampusKart",
                style: TextStyle(fontSize: 34, color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.1),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildActionCard(
                        context,
                        Icons.storefront,
                        "For Sell",
                        "Sell Items",
                            () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SellItemPage(onItemAdded: _addItemToList),
                          ),
                        )),
                    _buildActionCard(
                        context,
                        Icons.favorite_border,
                        "Wishlist",
                        "Saved Items",
                            () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const WishlistPage()),
                        )),
                    _buildActionCard(
                        context,
                        Icons.person_outline,
                        "Profile",
                        "My Account",
                            () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ProfilePage()),
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        "Categories",
                        style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildCategoryCard(
                            context,
                            "Electronics",
                            Icons.laptop_mac,
                                () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ItemListingPage(categoryName: 'Electronics', initialItems: allItems)))),
                        _buildCategoryCard(
                            context,
                            "Books",
                            Icons.menu_book,
                                () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ItemListingPage(categoryName: 'Books', initialItems: allItems)))),
                        _buildCategoryCard(
                            context,
                            "Others",
                            Icons.checkroom,
                                () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => ItemListingPage(categoryName: 'Others', initialItems: allItems)))),
                      ],
                    ),
                    const SizedBox(height: 40),
                    Image.asset(
                      'assets/images/campus_bg.jpeg',
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: const Color(0xFF6A5AE0)),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 35, color: const Color(0xFFE57373)),
            const SizedBox(height: 5),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// ITEM MODEL & LISTING PAGE
//////////////////////////////////////////////////////////////

class ItemModel {
  final String title;
  final String description;
  final String price;
  final String sellerName;
  final String category;
  final File? pickedImage; // Image uploaded via camera/gallery

  ItemModel({
    required this.title,
    required this.description,
    required this.price,
    required this.sellerName,
    required this.category,
    this.pickedImage,
  });
}

class ItemListingPage extends StatelessWidget {
  final String categoryName;
  final List<ItemModel> initialItems;

  const ItemListingPage({super.key, required this.categoryName, required this.initialItems});

  @override
  Widget build(BuildContext context) {
    // Filter items based on the category
    final filteredItems = initialItems.where((item) => item.category == categoryName).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: const Color(0xFF6A5AE0),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A5AE0), Color(0xFFF8BBD0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Placeholder for image based header as in image_0.png
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      child: Image.asset('assets/images/cummins_logo.png', height: 40),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Cummins College of Engineering",
                            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            "for Women, Nagpur",
                            style: TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            categoryName,
                            style:
                            const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: filteredItems.isEmpty
                      ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.category_outlined, size: 80, color: Colors.deepPurple.shade200),
                      const SizedBox(height: 10),
                      Text("No items in $categoryName yet!",
                          style: const TextStyle(fontSize: 18, color: Colors.grey)),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          // Add logic to add a mock item for demo, or navigate to SellItemPage
                          // This could launch the Sell Item flow
                        },
                        child: const Text("Post first item"),
                      )
                    ],
                  )
                      : ListView.builder(
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      return _buildItemCard(context, item);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItemCard(BuildContext context, ItemModel item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ItemDetailPage(item: item)),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: item.pickedImage != null
                    ? Image.file(
                  item.pickedImage!,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                )
                    : Container(
                  // Placeholder if no image is available
                  width: 80,
                  height: 80,
                  color: Colors.grey.shade200,
                  child: Icon(Icons.image, size: 40, color: Colors.grey.shade400),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.price,
                      style: const TextStyle(
                          color: Colors.green, fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Seller: ${item.sellerName}",
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// SELL ITEM PAGE (RE-IMPLEMENTED FOR FUNCTIONALITY)
//////////////////////////////////////////////////////////////

class SellItemPage extends StatefulWidget {
  final Function(ItemModel) onItemAdded;

  const SellItemPage({super.key, required this.onItemAdded});

  @override
  State<SellItemPage> createState() => _SellItemPageState();
}

class _SellItemPageState extends State<SellItemPage> {
  File? _image;
  final ImagePicker _picker = ImagePicker();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final sellerNameController = TextEditingController();
  String? _selectedCategory;
  final List<String> _categories = ['Electronics', 'Books', 'Others'];

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _addItem() {
    if (_image == null ||
        titleController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        priceController.text.isEmpty ||
        sellerNameController.text.isEmpty ||
        _selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all details and upload a photo")),
      );
      return;
    }

    final newItem = ItemModel(
      title: titleController.text,
      description: descriptionController.text,
      price: '₹${priceController.text}',
      sellerName: sellerNameController.text,
      category: _selectedCategory!,
      pickedImage: _image,
    );

    widget.onItemAdded(newItem);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Item posted successfully! 🎉")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6A5AE0), Color(0xFFF8BBD0)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView( // ✅ FIXED HERE
            child: Column(
              children: [
                _buildHeader(context),
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle("Upload Item Photo"),
                      const Text("Add a clear photo of your item",
                          style: TextStyle(color: Colors.grey, fontSize: 13)),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: _pickImage,
                        child: _buildUploadBox(),
                      ),
                      const SizedBox(height: 18),
                      _buildSectionTitle("Item Title"),
                      const SizedBox(height: 8),
                      _buildTextField(titleController, "Enter title"),
                      const SizedBox(height: 18),
                      _buildSectionTitle("Category"),
                      const SizedBox(height: 8),
                      _buildCategoryDropdown(),
                      const SizedBox(height: 18),
                      _buildSectionTitle("Description"),
                      const SizedBox(height: 8),
                      _buildTextField(descriptionController, "Write here...", maxLines: 3),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSectionTitle("Price"),
                                const SizedBox(height: 8),
                                _buildTextField(priceController, "Enter price",
                                    keyboardType: TextInputType.number),
                              ],
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSectionTitle("Seller Name"),
                                const SizedBox(height: 8),
                                _buildTextField(sellerNameController, "Your Name"),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      _buildBottomButtons(context),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 👇 REST FUNCTIONS SAME (NO CHANGE)

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: CircleAvatar(
              backgroundColor: Colors.white.withOpacity(0.3),
              child: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Text(
              "SELL AN ITEM",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildUploadBox() {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.deepPurple.shade100, width: 2),
        borderRadius: BorderRadius.circular(15),
        color: const Color(0xFFF8F7FF),
      ),
      child: _image == null
          ? const Center(child: Text("Tap to select photo"))
          : Image.file(_image!, fit: BoxFit.cover),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint,
      {int maxLines = 1, TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedCategory,
      hint: const Text("Select category"),
      items: _categories.map((e) {
        return DropdownMenuItem(value: e, child: Text(e));
      }).toList(),
      onChanged: (val) => setState(() => _selectedCategory = val),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Back"),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton(
            onPressed: _addItem,
            child: const Text("Post Item"),
          ),
        ),
      ],
    );
  }
}
//////////////////////////////////////////////////////////////
// ITEM DETAIL PAGE
//////////////////////////////////////////////////////////////

class ItemDetailPage extends StatelessWidget {
  final ItemModel item;

  const ItemDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        backgroundColor: const Color(0xFF6A5AE0),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (item.pickedImage != null)
              Image.file(
                item.pickedImage!,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              )
            else
              Container(
                width: double.infinity,
                height: 300,
                color: Colors.grey.shade200,
                child: Icon(Icons.image, size: 100, color: Colors.grey.shade400),
              ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        item.price,
                        style: const TextStyle(
                            fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.description,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Seller Information",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurple.shade100,
                      child: Text(item.sellerName[0].toUpperCase()),
                    ),
                    title: Text(item.sellerName),
                    subtitle: const Text("Verified Campus Seller"),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Logic to message the seller
                          },
                          icon: const Icon(Icons.message_outlined),
                          label: const Text("Message"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Logic to call the seller
                          },
                          icon: const Icon(Icons.call_outlined),
                          label: const Text("Call Seller"),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            backgroundColor: const Color(0xFF6A5AE0),
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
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

//////////////////////////////////////////////////////////////
// WISHLIST & PROFILE PAGES (UNTOUCHED STUBS)
//////////////////////////////////////////////////////////////

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  // Mock data for Wishlist items
  List<Map<String, String>> wishlistItems = [
    {"name": "HP Laptop Stand", "price": "₹450"},
    {"name": "Java Programming Guide", "price": "₹300"},
  ];

  List<Map<String, String>> filteredItems = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredItems = wishlistItems;
  }

  void _onSearchChanged(String query) {
    setState(() {
      filteredItems = wishlistItems
          .where((item) => item["name"]!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A5AE0), Color(0xFFF8BBD0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(top: 10, left: 16, right: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                  ),
                  child: Column(
                    children: [
                      // Search Bar
                      TextField(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        decoration: InputDecoration(
                          hintText: "Search your wishlist...",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // List or Empty State
                      Expanded(
                        child: filteredItems.isEmpty
                            ? _buildEmptyState(context)
                            : ListView.builder(
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            return Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                title: Text(filteredItems[index]["name"]!),
                                subtitle: Text(filteredItems[index]["price"]!),
                                trailing: const Icon(Icons.favorite, color: Colors.red),
                              ),
                            );
                          },
                        ),
                      ),
                      // Clear Wishlist Button
                      if (filteredItems.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: InkWell(
                            onTap: () => setState(() { wishlistItems.clear(); filteredItems.clear(); }),
                            child: Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(15)),
                              child: const Row(
                                children: [
                                  Icon(Icons.delete_outline, color: Colors.red),
                                  SizedBox(width: 10),
                                  Text("Clear Wishlist", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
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
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.favorite_border, size: 80, color: Colors.grey),
        const SizedBox(height: 10),
        const Text("Your wishlist is empty", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => Navigator.pop(context), // Drags back to HomePage
          child: const Text("Explore Items"),
        )
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
          const Text("Wishlist", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: const Color(0xFF6A5AE0),
        foregroundColor: Colors.white,
      ),
      body: const Center(child: Text("Manage your account settings here.")),
    );
  }
}