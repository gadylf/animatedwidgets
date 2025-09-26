// Page pour les animations déclaratives
import 'package:flutter/material.dart';

class DeclarativeAnimationsPage extends StatefulWidget {
  const DeclarativeAnimationsPage({super.key});
  @override
  DeclarativeAnimationsPageState createState() =>
      DeclarativeAnimationsPageState();
}

class DeclarativeAnimationsPageState extends State<DeclarativeAnimationsPage> {
  // État des animations
  bool _isExpanded = true;
  bool _isPositionned = true;
  bool _changePadding = true;
  double _scale = 1;
  Offset _offset = Offset(0, 0);
  double _opacity = 1.0;
  Alignment _alignment = Alignment.centerLeft;
  final _pageController = PageController();
  int _currentPage = 0;
  double _turns = 0;

  // Méthode pour changer l'état de l'AnimatedContainer
  void _expandContainer() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text("Declarative Animations"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _currentPage = index;
            });
          },
          physics: const BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          children: [
            _buildAnimatedContainer(),
            _buildAnimatedOpacity(),
            _buildAnimatedAlign(),
            _buildAnimatedRotation(),
            _buildAnimatedScale(),
            _buildAnimatedSlide(),
            _buildAnimatedPadding(),
            _buildAnimatedPositioned(),
          ],
        ),
      ),
    );
  }

  // Méthode pour construire l'AnimatedContainer
  Widget _buildAnimatedContainer() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Animated Container"),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: _expandContainer,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeIn,
            width: _isExpanded ? 200 : 100,
            height: 100,
            decoration: BoxDecoration(
              color: _isExpanded ? Colors.blue : Colors.red,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(child: Text(_isExpanded ? "Grand" : "Petit")),
          ),
        ),
      ],
    );
  }

  // Méthode pour construire l'AnimatedOpacity
  Widget _buildAnimatedOpacity() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Animated Opacity"),
        const SizedBox(height: 20),
        AnimatedOpacity(
          opacity: _opacity,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
          child: Container(
            height: 100,
            width: 200,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _opacity += _opacity < 1 ? 0.1 : 0.0;
                    });
                  },
                  icon: Icon(Icons.add_circle),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _opacity -= _opacity > 0 ? 0.1 : 0.0;
                    });
                  },
                  icon: Icon(Icons.remove_circle),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Méthode pour construire l'AnimatedAlign
  Widget _buildAnimatedAlign() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Animated Align"),
        const SizedBox(height: 20),
        AnimatedAlign(
          alignment: _alignment,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
          child: Container(
            height: 100,
            width: 200,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _alignment = Alignment.centerLeft;
                    });
                  },
                  icon: Icon(Icons.chevron_left, color: Colors.white),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _alignment = Alignment.centerRight;
                    });
                  },
                  icon: Icon(Icons.chevron_right, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Méthode pour construire l'AnimatedRotation
  Widget _buildAnimatedRotation() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Animated Rotation"),
        const SizedBox(height: 20),
        GestureDetector(
          onTap:
              () => setState(() {
                _turns = (_turns + 1) % 4;
              }),
          child: AnimatedRotation(
            turns: _turns,
            duration: Duration(seconds: 3),
            curve: Curves.easeIn,
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Icon(Icons.rotate_right, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Méthode pour construire l'AnimatedScale
  Widget _buildAnimatedScale() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Animated Scale"),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            setState(() {
              _scale = _scale == 1 ? 0.5 : 1;
            });
          },
          child: AnimatedScale(
            scale: _scale,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeIn,
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: Icon(Icons.scale, color: Colors.white)),
            ),
          ),
        ),
      ],
    );
  }

  // Méthode pour construire l'AnimatedSlide
  Widget _buildAnimatedSlide() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Animated Slide"),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            setState(() {
              _offset =
                  _offset.dx == 0
                      ? Offset(1, 1)
                      : Offset(_offset.dx - 1, _offset.dy - 1);
            });
          },
          child: AnimatedSlide(
            offset: _offset,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeIn,
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: Icon(Icons.slideshow, color: Colors.white)),
            ),
          ),
        ),
      ],
    );
  }

  // Méthode pour construire l'AnimatedPadding
  Widget _buildAnimatedPadding() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Animated Padding"),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            setState(() {
              _changePadding = !_changePadding;
            });
          },
          child: AnimatedPadding(
            padding:
                _changePadding
                    ? EdgeInsets.all(0)
                    : EdgeInsets.only(left: 140, right: 140),
            duration: Duration(milliseconds: 300),
            curve: Curves.easeIn,
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text("Padding", style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Méthode pour construire l'AnimatedPositioned
  Widget _buildAnimatedPositioned() {
    return Stack(
      children: [
        AnimatedPositioned(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeIn,
          top: _isPositionned ? 0 : 50,
          left: _isPositionned ? 0 : 50,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _isPositionned = !_isPositionned;
              });
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Animated Positioned"),
                const SizedBox(height: 20),
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(child: Icon(Icons.map, color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
