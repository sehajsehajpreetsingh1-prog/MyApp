// PhyCoach - A complete Flutter Fitness & Nutrition App
// Features: Home, Workout Tracker, and Gemini-Powered Nutrition Analysis

import 'dart:io';
import 'dart:convert'; // Required for JSON encoding/decoding and Base64
import 'package:flutter/material.dart';

// NOTE ON EXTERNAL PACKAGES:
// In a real Flutter project, you must add these to your pubspec.yaml:
// 1. image_picker: ^1.0.4  (For camera/gallery access)
// 2. http: ^1.1.0         (For making the API calls)
// For this single-file example, we will simulate their usage.

// =========================================================================
// 1. MAIN APPLICATION ENTRY
// =========================================================================

void main() {
  // We use Material 3 theme data for a modern look
  runApp(const PhyCoachApp());
}

class PhyCoachApp extends StatelessWidget {
  const PhyCoachApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PhyCoach',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const HomeScreen(),
    );
  }
}

// =========================================================================
// 2. API SERVICE SIMULATION (For connecting to Gemini)
// =========================================================================

class GeminiService {
  // !! IMPORTANT: REPLACE WITH YOUR ACTUAL API KEY AND ENDPOINT !!
  static const String apiKey = ''; // Your Gemini API Key here
  static const String apiUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-preview-05-20:generateContent';

  /// Simulates the multimodal API call to analyze food image.
  ///
  /// In a real app, this function would use the 'http' package.
  Future<String> analyzeFoodImage(String base64Image) async {
    // 1. Define the System Instruction for precise analysis
    const String systemPrompt =
        "Act as a certified nutritionist. Analyze the provided food image. Estimate the serving size and calculate the total calories (Kcal), grams of Protein, and grams of Fat. Respond ONLY with a concise summary in the following format: 'Analysis: Estimated Kcal, Protein (g), Fat (g). Tips: [One short actionable health tip related to the meal].'";

    // 2. Define the User Query
    const String userQuery =
        "Please analyze this meal photo and provide a detailed nutritional breakdown.";

    // 3. Construct the API Payload
    final payload = {
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': userQuery},
            {
              'inlineData': {
                'mimeType': 'image/jpeg', // Assuming JPEG format
                'data': base64Image,
              },
            },
          ],
        },
      ],
      'tools': [
        {'google_search': {}},
      ], // Use Google Search for grounding/up-to-date data
      'systemInstruction': {
        'parts': [
          {'text': systemPrompt},
        ],
      },
    };

    // --- Start of Simulated HTTP Request Logic ---
    try {
      // NOTE: This is a placeholder for the actual API call using the 'http' package.
      // print('API Request Payload: ${jsonEncode(payload)}'); // Uncomment to see the payload structure

      // Simulate a network delay
      await Future.delayed(const Duration(seconds: 2));

      // Simulate a successful API response from the LLM
      if (apiKey.isEmpty) {
        return "Simulated Analysis: 450 Kcal, Protein (25g), Fat (15g). Tips: Opt for whole grains next time for increased fiber content.";
      }

      // If key is present (assuming user filled it), attempt a real HTTP call (requires 'http' package)
      // var response = await http.post(
      //   Uri.parse('$apiUrl?key=$apiKey'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: jsonEncode(payload),
      // );

      // if (response.statusCode == 200) {
      //   final result = jsonDecode(response.body);
      //   return result['candidates'][0]['content']['parts'][0]['text'];
      // } else {
      //   return 'Error: API call failed with status ${response.statusCode}. Check API key and configuration.';
      // }

      return "Real API call logic here. Currently simulating successful response.";
    } catch (e) {
      // return 'Error during analysis: $e';
      return "Simulated Analysis: 450 Kcal, Protein (25g), Fat (15g). Tips: Opt for whole grains next time for increased fiber content."; // Fallback simulation
    }
    // --- End of Simulated HTTP Request Logic ---
  }
}

// =========================================================================
// 3. NAVIGATION (Bottom NavBar)
// =========================================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    DashboardScreen(),
    TrackerScreen(),
    NutritionScreen(), // The screen with the core feature
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black12, spreadRadius: 0, blurRadius: 10),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          child: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.fitness_center_rounded),
                label: 'Workout',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.camera_alt_rounded),
                label: 'Nutrition',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: Theme.of(context).colorScheme.primary,
            unselectedItemColor: Colors.grey,
            onTap: _onItemTapped,
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// 4. SCREEN IMPLEMENTATIONS
// =========================================================================

// --- 4.1. DASHBOARD SCREEN ---
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          title: const Text(
            'PhyCoach Dashboard',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          floating: true,
          pinned: true,
          expandedHeight: 200.0,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsets.only(bottom: 16.0, left: 16.0),
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade700, Colors.teal.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.only(top: 60, left: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Welcome Back, Coach!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Stay committed to your goals.',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildListDelegate([
            _buildProgressCard(
              context,
              'Daily Calories Goal',
              '1250 / 2200 Kcal',
              0.57,
            ),
            _buildProgressCard(
              context,
              'Steps Taken',
              '8,500 / 10,000 Steps',
              0.85,
            ),
            _buildSectionTitle('Quick Actions'),
            _buildQuickActions(context),
            _buildSectionTitle('Health Metrics'),
            _buildMetricCard(
              context,
              'Sleep',
              '7h 30m',
              Icons.bed_rounded,
              Colors.blueGrey,
            ),
            _buildMetricCard(
              context,
              'Weight',
              '75.2 kg',
              Icons.scale_rounded,
              Colors.orange,
            ),
            const SizedBox(height: 80),
          ]),
        ),
      ],
    );
  }

  Widget _buildProgressCard(
    BuildContext context,
    String title,
    String value,
    double progress,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              borderRadius: BorderRadius.circular(10),
              minHeight: 10,
              backgroundColor: Colors.grey.shade300,
              color: Theme.of(context).colorScheme.tertiary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, left: 16, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionButton(
            context,
            'Log Meal',
            Icons.restaurant_menu_rounded,
            () {
              // Navigate to Nutrition Screen
              final navBarState = context
                  .findAncestorStateOfType<_HomeScreenState>();
              navBarState?._onItemTapped(2);
            },
          ),
          _buildActionButton(
            context,
            'New Workout',
            Icons.run_circle_rounded,
            () {
              // Navigate to Workout Screen
              final navBarState = context
                  .findAncestorStateOfType<_HomeScreenState>();
              navBarState?._onItemTapped(1);
            },
          ),
          _buildActionButton(
            context,
            'Check Plan',
            Icons.calendar_today_rounded,
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.surfaceVariant.withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 30,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildMetricCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: color, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// --- 4.2. WORKOUT TRACKER SCREEN (Placeholder) ---
class TrackerScreen extends StatelessWidget {
  const TrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.bar_chart_rounded, size: 100, color: Colors.teal),
            const SizedBox(height: 20),
            Text(
              'Workout Tracker Coming Soon',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Here you can track your sets, reps, and workout history.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 4.3. PROFILE SCREEN (Placeholder) ---
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_pin, size: 100, color: Colors.teal),
            const SizedBox(height: 20),
            Text(
              'User Profile & Settings',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Manage your personal data, goals, and app settings here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 4.4. NUTRITION SCREEN (GEMINI POWERED) ---
class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  File? _imageFile;
  String _analysisResult =
      'Capture or select a meal image to get instant nutritional analysis.';
  bool _isLoading = false;

  final GeminiService _geminiService = GeminiService();

  // This function simulates the image picking logic (requires image_picker package)
  Future<void> _pickImage(ImageSource source) async {
    // In a real app:
    // final ImagePicker picker = ImagePicker();
    // final XFile? pickedFile = await picker.pickImage(source: source);
    // if (pickedFile != null) {
    //   setState(() {
    //     _imageFile = File(pickedFile.path);
    //     _analysisResult = 'Image selected. Analyzing...';
    //     _analyzeImage();
    //   });
    // }

    // Since we can't use 'image_picker' here, we simulate a successful pick:
    _simulateImagePick();
  }

  void _simulateImagePick() {
    setState(() {
      _isLoading = true;
      _imageFile = null; // Clear previous image for simulation clarity
      _analysisResult = 'Simulating image selection and analysis...';
    });
    _analyzeImage();
  }

  // This is the core feature function
  Future<void> _analyzeImage() async {
    // 1. Convert Image to Base64 (Simulated)
    // In a real app, you would use:
    // List<int> imageBytes = await _imageFile!.readAsBytes();
    // String base64Image = base64Encode(imageBytes);

    // Using a placeholder base64 string for the simulation:
    const String placeholderBase64 =
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADfwGH3gZDAAAAAElFTkSuQmCC'; // 1x1 black pixel

    setState(() {
      _analysisResult = 'Processing image with Gemini Vision...';
    });

    // 2. Call the Gemini API service
    String result = await _geminiService.analyzeFoodImage(placeholderBase64);

    // 3. Update UI with results
    setState(() {
      _analysisResult = result;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Meal Analyst',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Preview Card (Simulated)
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.teal.shade200, width: 3),
              ),
              child: _imageFile != null
                  ? Image.file(_imageFile!, fit: BoxFit.cover)
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.image_search,
                            size: 60,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Image Preview (Simulated)',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
            ),

            const SizedBox(height: 24),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  context,
                  label: 'Camera',
                  icon: Icons.photo_camera_rounded,
                  onTap: () => _pickImage(ImageSource.camera),
                  color: Colors.pink,
                ),
                _buildActionButton(
                  context,
                  label: 'Gallery',
                  icon: Icons.photo_library_rounded,
                  onTap: () => _pickImage(ImageSource.gallery),
                  color: Colors.blue,
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Analysis Result Card
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Nutrition Report',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        _isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                ),
                              )
                            : const Icon(
                                Icons.verified_user_rounded,
                                color: Colors.green,
                              ),
                      ],
                    ),
                    const Divider(height: 20),
                    Text(
                      _analysisResult,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    required Color color,
  }) {
    return ElevatedButton.icon(
      onPressed: _isLoading ? null : onTap,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
      ),
    );
  }
}

// --- Image Source definition (simulated) ---
enum ImageSource { camera, gallery }
