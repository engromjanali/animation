import 'package:flutter/material.dart';

// ===================== Implicit Animation ==========================
class ImplicitAnimationsDemo extends StatefulWidget {
  const ImplicitAnimationsDemo({super.key});

  @override
  State<ImplicitAnimationsDemo> createState() => _ImplicitAnimationsDemoState();
}

class _ImplicitAnimationsDemoState extends State<ImplicitAnimationsDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Implicit Animations')),
      body: SingleChildScrollView(child: AnimationColumn()),
    );
  }
}

class AnimationColumn extends StatefulWidget {
  const AnimationColumn({super.key});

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
