
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/gestures.dart';
void main() => runApp(MyApp());

/* ---------------- DATA MODEL ---------------- */
class Product {
  final String name;
  final String description;
  final int price;
  final String image;
  int quantity; 
  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    this.quantity = 1, 
  });
}

/* ---------------- MAIN APP ---------------- */
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cake Shop',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
    
      home: IntroSplashScreen(),
    );
  }
}

AppBar myAppBar(List<Product> cartItems, VoidCallback showCart) {
  return AppBar(
    title: Row(
      mainAxisSize: MainAxisSize.min, // Ensures the title stays centered
      children: [
        Icon(
          Icons.cake,
          color: Colors.pink[50], // Your requested color
          size: 26,
        ),
        SizedBox(width: 10), // Space between the icon and text
        Text(
          "Sweet Cake Shop",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontFamily: 'Cursive',

            fontSize: 25,
            letterSpacing: 1.2,

            shadows: [
              Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black45)
            ],
          ),
        ),
      ],
    ),
    centerTitle: true,
    backgroundColor: Colors.pinkAccent,
    actions: [
      Stack(
        children: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            color: Colors.white,
            onPressed: showCart,
          ),
          if (cartItems.isNotEmpty)
            Positioned(
              right: 6,
              top: 6,
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                    color: Colors.purpleAccent, shape: BoxShape.circle),
               
                child: Text(
                  "${cartItems.fold(0, (sum, item) => sum + item.quantity)}",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      )
    ],
  );
}
Widget myFooter(BuildContext context) { // Added context for navigation
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(vertical: 8),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.pink[100]!, Colors.pinkAccent],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          icon: Container(
            padding: EdgeInsets.all(8), // Space around icon
            decoration: BoxDecoration(
              color: Colors.pinkAccent, // White background
              shape: BoxShape.circle, // Circular shape
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
              ],
            ),
            child: Icon(Icons.home, color: Colors.white, size: 25), // Increased size
          ),
          onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => CakeHomePage())
          ),
        ),
       
        IconButton(
          icon: Container(
            padding: EdgeInsets.all(8), // Space around icon
            decoration: BoxDecoration(
              color: Colors.white, // White background
              shape: BoxShape.circle, // Circular shape
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
              ],
            ),
            child: Icon(Icons.person, color: Colors.pinkAccent, size: 25), // Increased size
          ),
          onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => AuthPage())
          ),
        ),
      ],
    ),
  );
}

class AuthPage extends StatefulWidget {
  @override
  _AuthPageState createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pinkAccent, Colors.pink[300]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: Text(
              isLogin ? "Welcome Back" : "Join the Shop",
              style: TextStyle(
                fontFamily: 'Cursive',
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink[50]!, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              margin: EdgeInsets.all(25),
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isLogin ? "Login" : "Sign Up",
                      style: TextStyle(
                        fontSize: 30,
                        fontFamily: 'Cursive',
                        fontWeight: FontWeight.w900,
                        color: Colors.pinkAccent,
                      ),
                    ),
                    SizedBox(height: 20),

                    /* ---------- SIMPLE FIELDS ---------- */
                    if (!isLogin) _buildSimpleField("Full Name", Icons.person_outline),
                    _buildSimpleField("Email", Icons.email_outlined),
                    _buildSimpleField("Password", Icons.lock_outline, isPassword: true),

                    SizedBox(height: 25),

                    /* ---------- BUTTON ---------- */
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [Colors.pinkAccent, Colors.pink[200]!]),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        onPressed: () {},
                        child: Text(
                          isLogin ? "Login" : "Sign Up",
                          style: TextStyle(fontSize: 24, color: Colors.white, fontFamily: 'Cursive', fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    TextButton(
                      onPressed: () => setState(() => isLogin = !isLogin),
                      child: Text(
                        isLogin ? "New here? Register" : "Already have an account? Login",
                        style: TextStyle(color: Colors.pinkAccent, fontFamily: 'Cursive', fontSize: 18,fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: myFooter(context),
    );
  }

  /* ---------- THE SIMPLIFIED FIELD CODE ---------- */
  Widget _buildSimpleField(String label, IconData icon, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        obscureText: isPassword,
        style: TextStyle(fontFamily: 'Cursive', fontSize: 22),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontFamily: 'Cursive', color: Colors.pinkAccent,fontWeight: FontWeight.w900),
          prefixIcon: Icon(icon, color: Colors.pinkAccent),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.pink[100]!),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.pinkAccent),
          ),
        ),
      ),
    );
  }
}
//First Page 
class IntroSplashScreen extends StatefulWidget {
  @override
  _IntroSplashScreenState createState() => _IntroSplashScreenState();
}

class _IntroSplashScreenState extends State<IntroSplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _bounceAnimation;

  // Variables for Location Selection
  bool _showLocationSelector = false;
  String _selectedCity = 'Lahore';
  List<String> _punjabCities = ['Lahore', 'Faisalabad', 'Rawalpindi', 'Gujranwala', 'Multan', 'Sialkot', 'Bahawalpur'];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _bounceAnimation = Tween<Offset>(begin: Offset(0.0, 0.0), end: Offset(0.0, -0.1))
        .chain(CurveTween(curve: Curves.easeInOut))
        .animate(_controller);

    _controller.forward();
    _controller.repeat(reverse: true);

    // Stop animation and show selector after 4 seconds
    Timer(Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _controller.stop(); // THIS STOPS THE ANIMATION
          _showLocationSelector = true;
        });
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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink[100]!, Colors.pinkAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The Cake Icon and Title
            SlideTransition(
              position: _bounceAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    Icon(Icons.cake, size: 100, color: Colors.white),
                    SizedBox(height: 20),
                    Text(
                      "Sweet Cake Shop",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 40,
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'Cursive',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Space between animation and selector
            SizedBox(height: 40),

            // Location Selector UI
            if (_showLocationSelector)
              Column(
                children: [
                  Text(
                    "Select your location in Punjab:",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'Cursive'
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 10)
                        ]
                    ),
                    child: DropdownButton<String>(
                      value: _selectedCity,
                      dropdownColor: Colors.white,
                      icon: Icon(Icons.location_on, color: Colors.pinkAccent),
                      items: _punjabCities.map((String city) {
                        return DropdownMenuItem(
                            value: city,
                            child: Text(
                                city,
                                style: TextStyle(color: Colors.pinkAccent,fontSize: 18, fontWeight: FontWeight.w900,fontFamily: 'Cursive'
                                )
                            )
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedCity = newValue!;
                        });
                      },
                      underline: SizedBox(), // Removes default line
                    ),
                  ),
                  SizedBox(height: 25),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pinkAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      padding: EdgeInsets.symmetric(horizontal: 35, vertical: 10),
                      elevation: 5,
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => CakeHomePage()),
                      );
                    },
                    child: Text(
                        "Continue to Shop",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, fontFamily: 'Cursive'
                        )
                    ),
                  )
                ],
              ),
          ],
        ),
      ),
    );
  }
}
/* ---------------- HOME PAGE ---------------- */
class CakeHomePage extends StatefulWidget {
  @override
  _CakeHomePageState createState() => _CakeHomePageState();
}

class _CakeHomePageState extends State<CakeHomePage> with TickerProviderStateMixin {
  List<Product> cartItems = [];

  // Animation Variables
  late AnimationController _trendingController;
  late Animation<Offset> _trendingBounceAnimation;

  final List<Product> cakes = [
    Product(name: "Chocolate Cake", description: "Rich chocolate cream cake", price: 15, image: "chocolate.jpg"),
    Product(name: "Strawberry Cake", description: "Fresh strawberry flavor", price: 18, image: "strawberry.jpg"),
    Product(name: "Vanilla Cake", description: "Soft vanilla sponge cake", price: 12, image: "vanilla.jpg"),
    Product(name: "Black Forest Cake", description: "Delicious cherry and chocolate cake", price: 20, image: "blackforest.jpg"),
    Product(name: "Blueberry Cake", description: "Fresh blueberries and cream", price: 17, image: "blueberry.jpg"),
  ];

  @override
  void initState() {
    super.initState();
    _trendingController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _trendingBounceAnimation = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(0, 0.08),
    ).animate(CurvedAnimation(
      parent: _trendingController,
      curve: Curves.easeInOut,
    ));
    _trendingController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _trendingController.dispose();
    super.dispose();
  }

  /* ---------------- RESTORED CHECKOUT & CART LOGIC ---------------- */
  void _addToCart(Product product) {

    setState(() {
      // Check if product already exists
      int index = cartItems.indexWhere((item) => item.name == product.name);

      if (index != -1) {
        cartItems[index].quantity++; // Purane item ki quantity barhao
      } else {
        product.quantity = 1; // Naye item ki quantity 1 set karo
        cartItems.add(product);
      }
    });
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Added to Cart", style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, fontFamily: 'Cursive', color: Colors.pinkAccent)),
        content: Text("${product.name} added successfully", textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, fontFamily: 'Cursive', color: Colors.purpleAccent)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text("OK", style: TextStyle(color: Colors.pinkAccent, fontFamily: 'Cursive',fontWeight: FontWeight.w900))),
        ],
      ),
    );
  }


  void _showCart() {
    // 1. Total Price Calculation (Price * Quantity)
    int total = cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
            "My Cart",
            style: TextStyle(
                color: Colors.pinkAccent,
                fontSize: 30,
                fontWeight: FontWeight.w900,
                fontFamily: 'Cursive',
                letterSpacing: 1.2,
                shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black45)]
            )
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (cartItems.isEmpty)
                  Text(
                      "Cart is empty",
                      style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.w900, fontSize: 20, fontFamily: 'Cursive')
                  )
                else
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.pink[50],
                      border: Border.all(color: Colors.pinkAccent, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...cartItems.map((item) => Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(border: Border.all(color: Colors.pinkAccent, width: 1), borderRadius: BorderRadius.circular(8)),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(7),
                                    child: Image.asset("assets/images/${item.image}", width: 45, height: 45, fit: BoxFit.cover)
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        item.name,
                                        style: TextStyle(fontSize: 18, color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive')
                                    ),
                                    // Quantity calculation display
                                    Text(
                                        " ${item.quantity} x \$${item.price} = \$${item.price * item.quantity}",
                                        style: TextStyle(fontSize: 14, color: Colors.purpleAccent, fontWeight: FontWeight.bold)
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )),
                        Divider(color: Colors.pinkAccent),
                        Center(
                            child: Text(
                                "Grand Total: \$${total}",
                                style: TextStyle(fontSize: 22, color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive')
                            )
                        ),
                      ],
                    ),
                  )
              ],
            ),
          ),
        ),
        actions: [
          if (cartItems.isNotEmpty)
            TextButton(
              onPressed: () {
                setState(() { cartItems.clear(); });

                Navigator.pop(ctx);

                showDialog(
                  context: context,
                  builder: (ctx2) => AlertDialog(
                    title: Text(
                        "Thank You!",
                        style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive', fontSize: 25)
                    ),
                    content: Text(
                        "Your order has been placed successfully.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive', fontSize: 20)
                    ),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(ctx2),
                          child: Text("OK", style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive'))
                      ),
                    ],
                  ),
                );
              },
              child: Text("Checkout", style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive', fontSize: 20)),
            ),
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text("Close", style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive', fontSize: 20))
          ),
        ],
      ),
    );
  }
  /* ---------------- HOME PAGE UI ---------------- */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(cartItems, _showCart),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.pink[50]!, Colors.pinkAccent], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: Column(
            children: [
              Image.asset("assets/images/banner.jpg", height: 250, width: double.infinity, fit: BoxFit.cover),

              // Welcome Section
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.pink, width: 2),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [BoxShadow(color: Colors.pinkAccent.withValues(alpha: 0.1), blurRadius: 15, offset: Offset(0, 8))],
                ),
                child: Column(
                  children: [
                    Icon(Icons.cake, color: Colors.pinkAccent, size: 50),
                    Text("Sweet Cake Shop!", textAlign: TextAlign.center, style: TextStyle(fontSize: 37, fontWeight: FontWeight.w900, color: Colors.purpleAccent, fontFamily: 'Cursive')),
                    Container(margin: EdgeInsets.only(top: 8), height: 3, width: 80, decoration: BoxDecoration(color: Colors.pinkAccent, borderRadius: BorderRadius.circular(10))),
                    SizedBox(height: 10),
                    Text("Discover the finest hand-crafted cakes made with organic ingredients and a dash of magic!", textAlign: TextAlign.center, style: TextStyle(fontSize: 19, color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive')),
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ProductsPage(cartItems: cartItems, addToCart: _addToCart, showCart: _showCart)));
                      },
                      icon: Icon(Icons.restaurant_menu, color: Colors.white),
                      label: Text("Our Menu & Products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white, fontFamily: 'Cursive')),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent, padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                    ),
                  ],
                ),
              ),


              // Trending Product (With Infinite Bounce Animation)
              SlideTransition(
                position: _trendingBounceAnimation,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.pink, width: 2),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.purpleAccent.withValues(alpha: 0.2), blurRadius: 10, offset: Offset(2, 4))],
                  ),
                  child: Column(
                    children: [
                      Text("StrawBerry Cake", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, fontFamily: 'Cursive', color: Colors.pinkAccent)),
                      Container(margin: EdgeInsets.only(top: 5), height: 3, width: 100, decoration: BoxDecoration(color: Colors.pink, borderRadius: BorderRadius.circular(10))),
                      SizedBox(height: 12),
                      ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.asset("assets/images/strawberry.jpg", width: double.infinity, height: 300, fit: BoxFit.cover)),
                      SizedBox(height: 12),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(text: "Our Trending Product To buy this, visit our ", style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, fontFamily: 'Cursive', color: Colors.pinkAccent)),
                            TextSpan(
                              text: "Products Page",
                              style: TextStyle(color: Colors.purpleAccent, fontSize: 25, fontWeight: FontWeight.w900, fontFamily: 'Cursive',),
                              recognizer: TapGestureRecognizer()..onTap = () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => ProductsPage(cartItems: cartItems, addToCart: _addToCart, showCart: _showCart)));
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),


              SizedBox(height: 20),
              // ------------------ About Us Container ------------------
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.pink[50],
                  border: Border.all(color: Colors.pink, width: 2),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pinkAccent.withValues(alpha: 0.2),
                      blurRadius: 6,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "About Us",
                      style: TextStyle(
                        fontSize: 40,
                        fontFamily: 'Cursive',
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent,
                        letterSpacing: 1.2,
                        shadows: [
                          Shadow(
                            offset: Offset(1, 1),
                            blurRadius: 2,
                            color: Colors.pinkAccent.withValues(alpha: 0.3),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),

                    Container(
                      margin: EdgeInsets.only(top: 5),
                      height: 3,
                      width: 100,
                      decoration: BoxDecoration(
                        color: Colors.pink,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Welcome to Sweet Cake Shop!\n"
                          "We bake delicious cakes with love and passion. "
                          "From chocolate to vanilla, strawberry to black forest, "
                          "we have flavors for every sweet tooth! "
                          "Come explore our fresh, hand-crafted cakes and make every occasion special. ",
                      style: TextStyle(
                        fontSize: 19,
                        color: Colors.purpleAccent,
                        fontWeight: FontWeight.w800,
                        fontFamily: 'Cursive',
                        fontStyle: FontStyle.italic,
                        letterSpacing: 0.5,
                        height: 1.6,
                        shadows: [
                          Shadow(
                            offset: Offset(0.5, 0.5),
                            blurRadius: 1,
                            color: Colors.pinkAccent.withValues(alpha: 0.3),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductsPage(
                              cartItems: cartItems,
                              addToCart: _addToCart,
                              showCart: _showCart,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Explore Cakes",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900,
                          fontFamily: 'Cursive',),
                      ),
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
      bottomNavigationBar: myFooter(context),
    );
  }
}


/* ---------------- PRODUCTS PAGE ---------------- */
class ProductsPage extends StatefulWidget {
  final List<Product> cartItems;
  final Function(Product) addToCart;
  final VoidCallback showCart;

  ProductsPage({required this.cartItems, required this.addToCart, required this.showCart});

  @override
  _ProductsPageState createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final List<Product> cakes = [
    Product(name: "Chocolate Cake", description: "Rich chocolate cream cake", price: 15, image: "chocolate.jpg"),
    Product(name: "Strawberry Cake", description: "Fresh strawberry flavor", price: 18, image: "strawberry.jpg"),
    Product(name: "Vanilla Cake", description: "Soft vanilla sponge cake", price: 12, image: "vanilla.jpg"),
    Product(name: "Black Forest Cake", description: "Delicious cherry and chocolate cake", price: 20, image: "blackforest.jpg"),
    Product(name: "Blueberry Cake", description: "Fresh blueberries and cream", price: 17, image: "blueberry.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(widget.cartItems, widget.showCart),

      // Wrap body in Container for gradient
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.pink[50]!, // darker purple
              Colors.pinkAccent,   // darker pink
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.all(10),
          itemCount: cakes.length,
          itemBuilder: (context, index) {
            return ProductBox(
              product: cakes[index],
              onAdd: () {
                setState(() {
                  widget.addToCart(cakes[index]);
                });
              },
            );
          },
        ),
      ),

      bottomNavigationBar: myFooter(context),
    );

  }
}

/* ---------------- PRODUCT BOX ---------------- */
class ProductBox extends StatefulWidget {
  final Product product;
  final VoidCallback onAdd;

  ProductBox({required this.product, required this.onAdd});

  @override
  _ProductBoxState createState() => _ProductBoxState();
}
class _ProductBoxState extends State<ProductBox> {
  int _rating = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.pinkAccent, width: 2),
      ),
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailPage(
                      product: widget.product,
                    ),
                  ),
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/images/${widget.product.image}",
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(width: 12),

            // Text Info + Rating
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 21,
                      color: Colors.pinkAccent,
                      fontFamily: 'Cursive',
                    ),
                  ),
                  SizedBox(height: 4),

                  SizedBox(height: 6),
                  Text(
                    "Price: \$${widget.product.price}",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.purpleAccent,fontFamily: 'Cursive'),
                  ),
                  SizedBox(height: 6),

                  // Star rating (5 stars)
                  Row(
                    children: List.generate(5, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _rating = index + 1;
                          });
                        },
                        child: Icon(
                          index < _rating ? Icons.star : Icons.star_border,
                          color: Colors.orange,
                          size: 20,
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            // Add to Cart Button
            Container(
              child: IconButton(
                icon: Icon(Icons.add_shopping_cart),
                color: Colors.pinkAccent,
                iconSize: 30,
                onPressed: widget.onAdd,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/* ---------------- PRODUCT DETAIL PAGE (ENHANCED) ---------------- */
class ProductDetailPage extends StatefulWidget {
  final Product product;

  ProductDetailPage({required this.product});

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final TextEditingController feedbackController = TextEditingController();

  // 1. Initial weight value for the slider
  double _currentWeight = 1.0;

  @override
  Widget build(BuildContext context) {
    // Calculate total price based on weight
    double totalPrice = widget.product.price * _currentWeight;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Product Details",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            fontFamily: 'Cursive',
            color: Colors.pink[50],
          ),
        ),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pink[50]!, Colors.pinkAccent],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            children: [
              /* ---------- PRODUCT IMAGE ---------- */
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.pinkAccent, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pinkAccent.withValues(alpha: 0.4),
                      blurRadius: 8,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    "assets/images/${widget.product.image}",
                    height: 280,
                    width: 250,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 20),

              /* ---------- PRODUCT NAME ---------- */
              Text(
                widget.product.name,
                style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Cursive',
                  letterSpacing: 1.2,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                widget.product.description,
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.pink,
                  height: 1.6,
                  fontWeight: FontWeight.w900,
                  fontFamily: 'Cursive',
                ),
                textAlign: TextAlign.center,
              ),
              /* ---------- SLIDER SECTION (NEW) ---------- */
              SizedBox(height: 15),
              Text(
                "Select Weight: ${_currentWeight.toStringAsFixed(1)} kg",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  fontFamily: 'Cursive',
                ),
              ),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: Colors.white,
                  inactiveTrackColor: Colors.pink[100],
                  thumbColor: Colors.pink,
                  overlayColor: Colors.pink.withValues(alpha: 0.2),
                  valueIndicatorTextStyle: TextStyle(fontFamily: 'Cursive', fontWeight: FontWeight.bold),
                ),
                child: Slider(
                  value: _currentWeight,
                  min: 0.5,
                  max: 5.0,
                  divisions: 9, // Allows 0.5, 1.0, 1.5... steps
                  label: "${_currentWeight}kg",
                  onChanged: (double value) {
                    setState(() {
                      _currentWeight = value; // 2. Update the state
                    });
                  },
                ),
              ),

              /* ---------- PRICE (UPDATED DYNAMICALLY) ---------- */
              Text(
                "Price: \$${totalPrice.toStringAsFixed(2)}",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  fontFamily: 'Cursive',
                  shadows: [Shadow(color: Colors.black26, offset: Offset(1, 1), blurRadius: 2)],
                ),
                textAlign: TextAlign.center,
              ),



              SizedBox(height: 18),
              /* ---------- FEEDBACK FIELD ---------- */
              TextField(
                controller: feedbackController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: "Write your feedback here...",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Colors.pinkAccent,
                    fontFamily: 'Cursive',
                    fontSize: 20,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),

              SizedBox(height: 18),

              /* ---------- SUBMIT FEEDBACK BUTTON ---------- */
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: Text("Thank You 💖", style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.w900, fontFamily: 'Cursive')),
                      content: Text("Feedback submitted for ${widget.product.name}!", textAlign: TextAlign.center, style: TextStyle(color: Colors.purpleAccent, fontFamily: 'Cursive', fontSize: 22, fontWeight: FontWeight.w900)),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx), child: Text("OK", style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold))),
                      ],
                    ),
                  );
                  feedbackController.clear();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink[100],
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text("Submit Feedback", style: TextStyle(fontSize: 20, fontFamily: 'Cursive', fontWeight: FontWeight.w900, color: Colors.pinkAccent)),
              ),

              SizedBox(height: 14),

              /* ---------- BACK BUTTON ---------- */
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink[100],
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text("Back", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, fontFamily: 'Cursive', color: Colors.pinkAccent)),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: myFooter(context),
    );
  }
}
