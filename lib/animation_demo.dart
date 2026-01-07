import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'dart:math' as math;
// ===================== Implicit Animation ==========================
class ImplicitAnimationsDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Implicit Animations Demo',
      home: Scaffold(
        appBar: AppBar(title: Text('Implicit Animations')),
        body: SingleChildScrollView(child: AnimationColumn()),
      ),
    );
  }
}

class AnimationColumn extends StatefulWidget {
  @override
  _AnimationColumnState createState() => _AnimationColumnState();
}

class _AnimationColumnState extends State<AnimationColumn> {
  bool _toggled = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // ShadowContainerDemo(),
          // 1. AnimatedContainer
          Section(
            title: "AnimatedContainer",
            child: AnimatedContainer(
              width: _toggled ? 200 : 100,
              height: _toggled ? 200 : 100,
              color: _toggled ? Colors.red : Colors.blue,
              alignment: _toggled
                  ? Alignment.topCenter
                  : Alignment.bottomCenter,
              duration: Duration(seconds: 1),
              curve: Curves.easeInOut,
              child: Center(child: Text("Container")),
            ),
            onPressed: () => setState(() => _toggled = !_toggled),
          ),

          SizedBox(height: 20),

          // 2. AnimatedOpacity
          Section(
            title: "AnimatedOpacity",
            child: AnimatedOpacity(
              opacity: _toggled ? 0.2 : 1.0,
              duration: Duration(seconds: 1),
              child: Container(
                width: 100,
                height: 100,
                color: Colors.green,
                child: Center(child: Text("Opacity")),
              ),
            ),
            onPressed: () => setState(() => _toggled = !_toggled),
          ),

          SizedBox(height: 20),

          // 3. AnimatedAlign
          Section(
            title: "AnimatedAlign",
            child: Container(
              width: 200,
              height: 100,
              color: Colors.orange.shade100,
              child: AnimatedAlign(
                alignment: _toggled ? Alignment.topRight : Alignment.bottomLeft,
                duration: Duration(seconds: 1),
                curve: Curves.easeInOut,
                child: Container(width: 50, height: 50, color: Colors.orange),
              ),
            ),
            onPressed: () => setState(() => _toggled = !_toggled),
          ),

          SizedBox(height: 20),

          // 4. AnimatedPadding
          Section(
            title: "AnimatedPadding",
            child: AnimatedPadding(
              padding: _toggled
                  ? EdgeInsets.all(50)
                  : EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              duration: Duration(seconds: 1),
              curve: Curves.easeInOut,
              child: Container(color: Colors.purple, width: 100, height: 100),
            ),
            onPressed: () => setState(() => _toggled = !_toggled),
          ),

          SizedBox(height: 20),

          // 5. AnimatedPositioned (requires Stack)
          Section(
            title: "AnimatedPositioned",
            child: Container(
              width: 200,
              height: 100,
              color: Colors.grey.shade300,
              child: Stack(
                children: [
                  AnimatedPositioned(
                    duration: Duration(seconds: 1),
                    left: _toggled ? 100 : 0,
                    top: _toggled ? 0 : 50,
                    child: Container(width: 50, height: 50, color: Colors.blue),
                  ),
                ],
              ),
            ),
            onPressed: () => setState(() => _toggled = !_toggled),
          ),

          SizedBox(height: 20),

          // 6. AnimatedCrossFade
          Section(
            title: "AnimatedCrossFade",
            child: AnimatedCrossFade(
              firstChild: Container(
                width: 100,
                height: 100,
                color: Colors.red,
                child: Center(child: Text("A")),
              ),
              secondChild: Container(
                width: 100,
                height: 100,
                color: Colors.green,
                child: Center(child: Text("B")),
              ),
              crossFadeState: _toggled
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: Duration(seconds: 1),
            ),
            onPressed: () => setState(() => _toggled = !_toggled),
          ),
        ],
      ),
    );
  }
}

// Reusable Section Widget
class Section extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback onPressed;

  Section({required this.title, required this.child, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        child,
        SizedBox(height: 10),
        ElevatedButton(onPressed: onPressed, child: Text("Animate $title")),
      ],
    );
  }
}

// ==================== Explicit Animation ============================

class ExplicitAnimationDemo extends StatelessWidget {
  const ExplicitAnimationDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explicit Animation Demos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(
            context,
            'Basic AnimationController',
            const BasicControllerDemo(),
          ),
          _buildMenuItem(context, 'Tween Animations', const TweenDemo()),
          _buildMenuItem(
            context,
            'Curved Animations',
            const CurvedAnimationDemo(),
          ),
          _buildMenuItem(context, 'Multiple Tweens', const MultipleTweenDemo()),
          _buildMenuItem(
            context,
            'Chained Animations',
            const ChainedAnimationDemo(),
          ),
          _buildMenuItem(
            context,
            'Staggered Animations',
            const StaggeredAnimationDemo(),
          ),
          _buildMenuItem(
            context,
            'AnimatedBuilder',
            const AnimatedBuilderDemo(),
          ),
          _buildMenuItem(
            context,
            'Custom Painter Animation',
            const CustomPainterDemo(),
          ),
          _buildMenuItem(
            context,
            'Physics Simulation',
            const PhysicsAnimationDemo(),
          ),
          _buildMenuItem(context, 'Hero Animation', const HeroAnimationDemo()),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, Widget page) {
    return Card(
      color: Theme.of(context).colorScheme.primary,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title, style: TextStyle(color: Theme.of(context).primaryColor)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () =>
            Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }
}

// 1. Basic AnimationController Demo
class BasicControllerDemo extends StatefulWidget {
  const BasicControllerDemo({Key? key}) : super(key: key);

  @override
  State<BasicControllerDemo> createState() => _BasicControllerDemoState();
}

class _BasicControllerDemoState extends State<BasicControllerDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Basic AnimationController')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                print(_controller.value);
                return Column(
                  children: [
                    Text(
                      'Value: ${_controller.value.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: 200 + _controller.value * 100,
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.blue.withAlpha(
                          (_controller.value * 255).toInt().clamp(50, 255),
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${(_controller.value * 100).toInt()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => _controller.forward(),
                  child: const Text('Forward'),
                ),
                ElevatedButton(
                  onPressed: () => _controller.reverse(),
                  child: const Text('Reverse'),
                ),
                ElevatedButton(
                  onPressed: () => _controller.repeat(),
                  child: const Text('Repeat'),
                ),
                ElevatedButton(
                  onPressed: () => _controller.reset(),
                  child: const Text('Reset'),
                ),
                ElevatedButton(
                  onPressed: () => _controller.stop(),
                  child: const Text('Stop'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 2. Tween Animation Demo
class TweenDemo extends StatefulWidget {
  const TweenDemo({Key? key}) : super(key: key);

  @override
  State<TweenDemo> createState() => _TweenDemoState();
}

class _TweenDemoState extends State<TweenDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sizeAnimation;
  late Animation<Color?> _colorAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _sizeAnimation = Tween<double>(begin: 50, end: 200).animate(_controller);
    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.red,
    ).animate(_controller);
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tween Animations')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _rotationAnimation.value,
                  child: Container(
                    width: _sizeAnimation.value,
                    height: _sizeAnimation.value,
                    decoration: BoxDecoration(
                      color: _colorAnimation.value,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                if (_controller.status == AnimationStatus.completed) {
                  _controller.reverse();
                } else {
                  _controller.forward();
                }
              },
              child: const Text('Animate'),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. Curved Animation Demo
class CurvedAnimationDemo extends StatefulWidget {
  const CurvedAnimationDemo({Key? key}) : super(key: key);

  @override
  State<CurvedAnimationDemo> createState() => _CurvedAnimationDemoState();
}

class _CurvedAnimationDemoState extends State<CurvedAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Curve> _curves = [
    Curves.linear,
    Curves.easeIn,
    Curves.easeOut,
    Curves.easeInOut,
    Curves.bounceIn,
    Curves.bounceOut,
    Curves.elasticIn,
    Curves.elasticOut,
  ];
  int _selectedCurve = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: _curves[_selectedCurve],
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Curved Animations')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: AnimatedBuilder(
                animation: curvedAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, -200 * curvedAnimation.value),
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        color: Colors.purple,
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                DropdownButton<int>(
                  value: _selectedCurve,
                  isExpanded: true,
                  items: List.generate(_curves.length, (i) {
                    return DropdownMenuItem(
                      value: i,
                      child: Text(_curves[i].toString().split('.').last),
                    );
                  }),
                  onChanged: (value) {
                    setState(() => _selectedCurve = value!);
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    _controller.reset();
                    _controller.forward();
                  },
                  child: const Text('Animate'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 4. Multiple Tween Demo
class MultipleTweenDemo extends StatefulWidget {
  const MultipleTweenDemo({Key? key}) : super(key: key);

  @override
  State<MultipleTweenDemo> createState() => _MultipleTweenDemoState();
}

class _MultipleTweenDemoState extends State<MultipleTweenDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _opacityAnimation = Tween<double>(
      begin: 0.2,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _rotateAnimation = Tween<double>(
      begin: 0,
      end: math.pi * 2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Multiple Tweens')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return SlideTransition(
                  position: _slideAnimation,
                  child: Transform.rotate(
                    angle: _rotateAnimation.value,
                    child: Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Opacity(
                        opacity: _opacityAnimation.value,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.orange, Colors.pink],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(
                            Icons.star,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                if (_controller.isCompleted) {
                  _controller.reverse();
                } else {
                  _controller.forward();
                }
              },
              child: const Text('Toggle Animation'),
            ),
          ],
        ),
      ),
    );
  }
}

// 5. Chained Animation Demo
class ChainedAnimationDemo extends StatefulWidget {
  const ChainedAnimationDemo({Key? key}) : super(key: key);

  @override
  State<ChainedAnimationDemo> createState() => _ChainedAnimationDemoState();
}

class _ChainedAnimationDemoState extends State<ChainedAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _phase1;
  late Animation<double> _phase2;
  late Animation<double> _phase3;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _phase1 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.33, curve: Curves.easeIn),
      ),
    );

    _phase2 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.33, 0.66, curve: Curves.easeIn),
      ),
    );

    _phase3 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.66, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chained Animations')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildCircle('1', _phase1.value, Colors.blue),
                    _buildCircle('2', _phase2.value, Colors.green),
                    _buildCircle('3', _phase3.value, Colors.red),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                _controller.reset();
                _controller.forward();
              },
              child: const Text('Start Chain'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircle(String label, double progress, Color color) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color.withOpacity(progress),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text('${(progress * 100).toInt()}%'),
      ],
    );
  }
}

// 6. Staggered Animation Demo
class StaggeredAnimationDemo extends StatefulWidget {
  const StaggeredAnimationDemo({Key? key}) : super(key: key);

  @override
  State<StaggeredAnimationDemo> createState() => _StaggeredAnimationDemoState();
}

class _StaggeredAnimationDemoState extends State<StaggeredAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staggered Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Column(
                  children: List.generate(5, (index) {
                    final start = index * 0.15;
                    final end = start + 0.4;

                    final animation = Tween<double>(begin: 0, end: 1).animate(
                      CurvedAnimation(
                        parent: _controller,
                        curve: Interval(
                          start,
                          end.clamp(0, 1),
                          curve: Curves.easeOut,
                        ),
                      ),
                    );

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Transform.translate(
                        offset: Offset(300 * (1 - animation.value), 0),
                        child: Opacity(
                          opacity: animation.value,
                          child: Container(
                            width: 200,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors
                                  .primaries[index % Colors.primaries.length],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                'Item ${index + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                );
              },
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                _controller.reset();
                _controller.forward();
              },
              child: const Text('Animate'),
            ),
          ],
        ),
      ),
    );
  }
}

// 7. AnimatedBuilder Demo
class AnimatedBuilderDemo extends StatefulWidget {
  const AnimatedBuilderDemo({Key? key}) : super(key: key);

  @override
  State<AnimatedBuilderDemo> createState() => _AnimatedBuilderDemoState();
}

class _AnimatedBuilderDemoState extends State<AnimatedBuilderDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimatedBuilder')),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: List.generate(8, (index) {
                final angle =
                    (index * math.pi * 2 / 8) +
                    (_controller.value * math.pi * 2);
                final radius = 100.0;

                // routed left/right
                return Transform.translate(
                  offset: Offset(
                    radius * math.cos(angle),
                    radius * math.sin(angle),
                  ),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.primaries[index % Colors.primaries.length],
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}

// 8. Custom Painter Animation Demo
class CustomPainterDemo extends StatefulWidget {
  const CustomPainterDemo({Key? key}) : super(key: key);

  @override
  State<CustomPainterDemo> createState() => _CustomPainterDemoState();
}

class _CustomPainterDemoState extends State<CustomPainterDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Painter Animation')),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              size: const Size(300, 300),
              painter: WavePainter(_controller.value),
            );
          },
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double progress;

  WavePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    final waveHeight = 30.0;
    final waveLength = size.width / 2;

    path.moveTo(0, size.height / 2);

    for (double x = 0; x <= size.width; x++) {
      final y =
          size.height / 2 +
          waveHeight *
              math.sin(
                (x / waveLength * 2 * math.pi) + (progress * 2 * math.pi),
              );
      path.lineTo(x, y);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) => true;
}

// 9. Physics Animation Demo
class PhysicsAnimationDemo extends StatefulWidget {
  const PhysicsAnimationDemo({Key? key}) : super(key: key);

  @override
  State<PhysicsAnimationDemo> createState() => _PhysicsAnimationDemoState();
}

class _PhysicsAnimationDemoState extends State<PhysicsAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = Tween<double>(begin: 0, end: 300).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _runAnimation() {
    _controller.reset();
    _controller.animateWith(
      SpringSimulation(
        const SpringDescription(mass: 1, stiffness: 100, damping: 10),
        0,
        300,
        0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Physics Simulation')),
      body: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Stack(
                  children: [
                    Positioned(
                      top: _animation.value,
                      left: MediaQuery.of(context).size.width / 2 - 25,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: _runAnimation,
              child: const Text('Drop Ball (Spring Physics)'),
            ),
          ),
        ],
      ),
    );
  }
}

// 10. Hero Animation Demo
class HeroAnimationDemo extends StatelessWidget {
  const HeroAnimationDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Animation')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HeroDetailPage()),
            );
          },
          child: Hero(
            tag: 'hero-image',
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.star, color: Colors.white, size: 50),
            ),
          ),
        ),
      ),
    );
  }
}

class HeroDetailPage extends StatelessWidget {
  const HeroDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Detail')),
      body: Center(
        child: Hero(
          tag: 'hero-image',
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.star, color: Colors.white, size: 150),
          ),
        ),
      ),
    );
  }
}
