import 'package:dating_assignment/presentation/widgets/kt_logo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../utils/responsive.dart';
import '../controllers/home_controller.dart';
import '../../data/models/profile_model.dart';
import '../widgets/no_cards_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final HomeController controller = Get.put(HomeController());
  late AnimationController _animationController;
  double _dragStartX = 0;
  double _dragStartY = 0;
  double _currentX = 0;
  double _currentY = 0;
  bool _isSwiping = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _animateCardOut(bool isRight) {
    final screenWidth = MediaQuery.of(context).size.width;
    final targetX = isRight ? screenWidth * 1.5 : -screenWidth * 1.5;

    _animationController.reset();
    final animation = Tween<double>(begin: _currentX, end: targetX).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    animation.addListener(() {
      if (mounted) {
        setState(() {
          _currentX = animation.value;
        });
      }
    });

    _animationController.forward().then((_) {
      if (mounted) {
        if (isRight) {
          controller.swipeRight();
        } else {
          controller.swipeLeft();
        }
        Future.delayed(const Duration(milliseconds: 100), () {
          if (mounted && !controller.hasMoreProfiles) {
            NoCardsDialog.show(
              context,
              onSubscribe: () {
                Navigator.of(context).pop();
                controller.subscribe();
                // Reload profiles after subscription
                controller.loadProfiles();
                controller.currentProfileIndex.value = 0;
              },
              onClose: () {
                Navigator.of(context).pop();
              },
            );
          }
        });

        setState(() {
          _currentX = 0;
          _currentY = 0;
          _isSwiping = false;
        });
        _animationController.reset();
      }
    });
  }

  void _animateCardBack() {
    _animationController.reset();
    final animation = Tween<double>(begin: _currentX, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    animation.addListener(() {
      if (mounted) {
        setState(() {
          _currentX = animation.value;
          _currentY = animation.value * 0.1;
        });
      }
    });

    _animationController.forward().then((_) {
      if (mounted) {
        setState(() {
          _currentX = 0;
          _currentY = 0;
          _isSwiping = false;
        });
        _animationController.reset();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Obx(() {
          if (controller.profiles.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final currentIndex = controller.currentProfileIndex.value;
          if (currentIndex >= controller.profiles.length) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                NoCardsDialog.show(
                  context,
                  onSubscribe: () {
                    Navigator.of(context).pop();
                    controller.subscribe();
                    controller.loadProfiles();
                    controller.currentProfileIndex.value = 0;
                  },
                  onClose: () {
                    Navigator.of(context).pop();
                  },
                );
              }
            });
            return const Center(
              child: Text(
                'Out of swipes',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final currentProfile = controller.profiles[currentIndex];
          final nextProfile = currentIndex + 1 < controller.profiles.length
              ? controller.profiles[currentIndex + 1]
              : null;

          return Column(
            children: [
              _buildTopNavigationBar(context),
              Expanded(
                child: Stack(
                  children: [
                    if (nextProfile != null)
                      Positioned.fill(
                        child: Center(
                          child: Transform.scale(
                            scale: 0.95,
                            child: Opacity(
                              opacity: 0.5,
                              child: _buildProfileCard(
                                context,
                                nextProfile,
                                isNext: true,
                              ),
                            ),
                          ),
                        ),
                      ),
                    Positioned.fill(
                      child: Center(
                        child: _buildSwipeableCard(context, currentProfile),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildTopNavigationBar(BuildContext context) {
    return Container(
      padding: Responsive.padding(context, horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: Responsive.padding(context, all: 8),

              child: Icon(
                Icons.menu,
                color: const Color(0xFFD4AF37),
                size: Responsive.fontSize(context, 30),
              ),
            ),
          ),
          KTLogo(
            size: Responsive.getResponsiveValue(
              context,
              mobile: 40,
              tablet: 50,
              desktop: 60,
            ),
          ),
          Container(
            width: Responsive.getResponsiveValue(
              context,
              mobile: 40,
              tablet: 44,
              desktop: 48,
            ),
            height: Responsive.getResponsiveValue(
              context,
              mobile: 40,
              tablet: 44,
              desktop: 48,
            ),

            child: Icon(
              Icons.notifications,
              color: const Color(0xFFD4AF37),
              size: Responsive.fontSize(context, 30),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwipeableCard(BuildContext context, ProfileModel profile) {
    return Transform.translate(
      offset: Offset(_currentX, _currentY),
      child: Transform.rotate(
        angle: _currentX * 0.001,
        child: _buildProfileCard(context, profile),
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context,
    ProfileModel profile, {
    bool isNext = false,
  }) {
    return GestureDetector(
      onPanStart: isNext || _isSwiping
          ? null
          : (details) {
              setState(() {
                _dragStartX = details.globalPosition.dx;
                _dragStartY = details.globalPosition.dy;
              });
            },
      onPanUpdate: isNext || _isSwiping
          ? null
          : (details) {
              setState(() {
                _currentX = details.globalPosition.dx - _dragStartX;
                _currentY = (details.globalPosition.dy - _dragStartY) * 0.1;
              });
            },
      onPanEnd: isNext || _isSwiping
          ? null
          : (details) {
              final screenWidth = MediaQuery.of(context).size.width;
              final threshold = screenWidth * 0.25;
              final dragDistance =
                  (details.velocity.pixelsPerSecond.dx.abs() +
                  details.velocity.pixelsPerSecond.dy.abs());

              // Check if it was a tap (minimal movement) or a swipe
              if (_currentX.abs() < 10 &&
                  _currentY.abs() < 10 &&
                  dragDistance < 100) {
                // It's a tap - navigate to profile detail
                controller.viewProfileDetail(profile);
              } else if (_currentX.abs() > threshold) {
                // Swipe detected - animate out
                _isSwiping = true;
                _animateCardOut(_currentX > 0);
              } else {
                // Snap back
                _isSwiping = true;
                _animateCardBack();
              }
            },
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: Responsive.spacing(context, 20),
          vertical: Responsive.spacing(context, 40),
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Responsive.spacing(context, 20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Responsive.spacing(context, 20)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Profile image
              if (profile.imageUrl != null)
                Image.network(
                  profile.imageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[800],
                      child: const Center(
                        child: Icon(
                          Icons.person,
                          size: 100,
                          color: Colors.white54,
                        ),
                      ),
                    );
                  },
                )
              else
                Container(
                  color: Colors.grey[800],
                  child: const Center(
                    child: Icon(Icons.person, size: 100, color: Colors.white54),
                  ),
                ),
              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                    stops: const [0.5, 1.0],
                  ),
                ),
              ),
              // Profile info
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        profile.name.toUpperCase(),
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 32),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                      SizedBox(height: Responsive.spacing(context, 8)),
                      if (profile.profession != null && profile.age > 0)
                        Text(
                          '${profile.profession}, ${profile.age}',
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 18),
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      else if (profile.profession != null)
                        Text(
                          profile.profession!,
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 18),
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      else if (profile.age > 0)
                        Text(
                          '${profile.age}',
                          style: TextStyle(
                            fontSize: Responsive.fontSize(context, 18),
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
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
}
