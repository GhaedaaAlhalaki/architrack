import 'package:architrack/controller/build_typecontroller.dart';
import 'package:architrack/view/subtype.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class BuildingTypeSelectionPage extends StatefulWidget {
  const BuildingTypeSelectionPage({super.key});

  @override
  _BuildingTypeSelectionPageState createState() =>
      _BuildingTypeSelectionPageState();
}

class _BuildingTypeSelectionPageState extends State<BuildingTypeSelectionPage>
    with TickerProviderStateMixin {
  final BuildingTypeController controller = Get.put(BuildingTypeController());

  late List<AnimationController> _controllers;
  late List<Animation<Offset>> _slideAnimations;
  late List<Animation<double>> _fadeAnimations;
  late List<AnimationController> _floatingControllers;
  late List<Animation<Offset>> _floatingAnimations;

  final List<Map<String, dynamic>> options = [
    {'id': 1, 'title': 'سكني', 'image': 'assets/villa.jpeg', 'icon': Icons.home},
    {'id': 2, 'title': 'غير سكني', 'image': 'assets/mol.jpg', 'icon': Icons.business},
  ];

  @override
  void initState() {
    super.initState();
    _initAnimations();
  }

  void _initAnimations() {
    _controllers = [];
    _slideAnimations = [];
    _fadeAnimations = [];
    _floatingControllers = [];
    _floatingAnimations = [];

    for (int i = 0; i < options.length; i++) {
      final controllerAnim = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200),
      );

      final beginOffset = i % 2 == 0 ? const Offset(1.0, 0) : const Offset(-1.0, 0);
      final slideAnim = TweenSequence<Offset>([
        TweenSequenceItem(
          tween: Tween(begin: beginOffset, end: const Offset(0.05, 0))
              .chain(CurveTween(curve: Curves.easeOut)),
          weight: 70,
        ),
        TweenSequenceItem(
          tween: Tween(begin: const Offset(0.05, 0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeOut)),
          weight: 30,
        ),
      ]).animate(controllerAnim);

      final fadeAnim = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(parent: controllerAnim, curve: Curves.easeIn));

      _controllers.add(controllerAnim);
      _slideAnimations.add(slideAnim);
      _fadeAnimations.add(fadeAnim);

      // Floating effect controller
      final floatController = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 2000 + (i * 200)),
      )..repeat(reverse: true);

      final floatAnim = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(0, -0.015),
      ).animate(CurvedAnimation(parent: floatController, curve: Curves.easeInOut));

      _floatingControllers.add(floatController);
      _floatingAnimations.add(floatAnim);

      // تأخير ظهور كل كارد
      Future.delayed(Duration(milliseconds: i * 300), () {
        if (mounted) controllerAnim.forward();
      });
    }
  }

  @override
  void dispose() {
    for (var c in _controllers) c.dispose();
    for (var f in _floatingControllers) f.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("اختر نوع البناء"),
        centerTitle: true,
        backgroundColor: Colors.amber[600],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          padding:
          const EdgeInsets.only(top: 40, left: 30, right: 30, bottom: 40),
          child: Column(
            children: [
              // ===================== الكاردات =====================
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options[index];

                    return AnimatedBuilder(
                      animation: _controllers[index],
                      builder: (context, child) {
                        return Opacity(
                          opacity: _fadeAnimations[index].value,
                          child: SlideTransition(
                            position: _slideAnimations[index],
                            child: SlideTransition(
                              position: _floatingAnimations[index],
                              child: _buildOptionCard(
                                title: option['title'],
                                imagePath: option['image'],
                                icon: option['icon'],
                                onTap: () {
                                  controller.selectType(
                                      option['id'], option['title']);
                                  controller.sendTypeAndNavigate(() {
                                    Get.to(
                                          () => SubtypePage(
                                        parentId: option['id'],
                                        typeName: option['title'],
                                      ),
                                      transition: Transition.fade,
                                      duration: const Duration(milliseconds: 500),
                                    );
                                  });
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // ===================== فاصل =====================
              const SizedBox(height: 24),

              // ===================== Lottie =====================
              Lottie.asset(
                'assets/lottie/Animation - 1747388524593.json',
                height: 100,
              ),
              const SizedBox(height: 6),

              // ===================== الوصف =====================
              const Text(
                "ابدأ باختيار نوع البناء لبدء مشروعك المعماري",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required String title,
    required String imagePath,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isPressed = false;

        return GestureDetector(
          onTapDown: (_) => setState(() => isPressed = true),
          onTapUp: (_) {
            setState(() => isPressed = false);
            onTap();
          },
          onTapCancel: () => setState(() => isPressed = false),
          child: AnimatedScale(
            scale: isPressed ? 0.97 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Colors.amber.shade300,
                    Colors.amber.shade600,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.shade400
                        .withOpacity(isPressed ? 0.2 : 0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.asset(
                      imagePath,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: 60,
                    padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade600,
                      borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(20)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icon, color: Colors.white, size: 24),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
