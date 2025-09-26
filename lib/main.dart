import 'package:animatedwidgets/theme/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'providers/theme_provider.dart';
import 'theme/theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ThemeProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Animated Widgets',

      themeMode: themeProvider.themeMode,
      theme: lightTheme,
      darkTheme: darkTheme,
      home: const MyHomePage(title: 'Animated Widgets'),
    );
  }
}

class Chaise extends StatefulWidget {
  final bool isActive;
  final VoidCallback onTap;

  const Chaise({super.key, required this.isActive, required this.onTap});

  @override
  State<Chaise> createState() => ChaiseState();
}

class ChaiseState extends State<Chaise> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) {
        print('Chaise touchée');
      },
      onTap: () {
        print('Chaise cliquée');
        widget.onTap();
      },
      child: Container(
        width: 40,
        height: 40,

        padding: EdgeInsets.all(10),
        color: Colors.transparent,
        child: Column(
          children: [
            Container(
              height: 3,
              width: 20,
              decoration: BoxDecoration(
                color:
                    widget.isActive
                        ? Theme.of(context).colorScheme.appOrange
                        : Colors.grey.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 1),
            Container(
              height: 15,
              width: 20,
              decoration: BoxDecoration(
                color:
                    widget.isActive
                        ? Theme.of(context).colorScheme.appOrange
                        : Colors.grey.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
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
  bool _isSquare = false;
  bool _isRoundTable =
      true; // true pour table ronde (8 chaises), false pour rectangulaire (18 chaises)
  List<bool> _activeChairs = List.generate(
    18,
    (index) => true,
  ); // true = active, false = grisée
  int _sliderValue = 0;

  // Méthode pour changer l'état de l'AnimatedContainer
  void _expandContainer() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Switch.adaptive(
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme(value);
            },
          ),
        ],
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
            // _buildAnimatedContainer(),
            // _buildAnimatedOpacity(),
            // _buildAnimatedAlign(),
            // _buildAnimatedRotation(),
            // _buildAnimatedScale(),
            // _buildAnimatedSlide(),
            // _buildAnimatedPadding(),
            // _buildAnimatedPositioned(),
            // _tableTournante(),
            //CustomSlider(maxValue: 35),
            // ChatScreen()
          ],
        ),
      ),
    );
  }

  Widget _tableTournante() {
    // Calculer le nombre de chaises sélectionnées
    int selectedChairs = _activeChairs.where((chair) => chair).length;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: _toggleTableType,
          child: Text(
            _isRoundTable ? 'Passer à 18 chaises' : 'Passer à 8 chaises',
          ),
        ),
        const SizedBox(height: 20),
        !_isRoundTable
            ? const SizedBox.shrink()
            : ElevatedButton(
              onPressed: () {
                setState(() {
                  _isSquare = !_isSquare;
                });
              },
              child: Text(_isSquare ? 'Table ronde' : 'Table carrée'),
            ),
        const SizedBox(height: 20),
        Text(
          "Chaises sélectionnées: $selectedChairs/${_activeChairs.length}",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onHorizontalDragUpdate: (details) {
            setState(() {
              _turns -= details.delta.dx / 200;
            });
          },
          child: Container(
            height: 400,
            width: 400,
            color: Colors.transparent,
            child: AnimatedRotation(
              turns: _turns,
              duration: Duration(milliseconds: 1000),
              curve: Curves.easeOut,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // La table
                  Container(
                    height:
                        (_isRoundTable && !_isSquare)
                            ? 150
                            : (_isRoundTable && _isSquare)
                            ? 120
                            : 150,
                    width:
                        (_isRoundTable && !_isSquare)
                            ? 150
                            : (_isRoundTable && _isSquare)
                            ? 120
                            : 250,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.appOrange,
                      shape:
                          (_isRoundTable && !_isSquare)
                              ? BoxShape.circle
                              : BoxShape.rectangle,
                      borderRadius:
                          (_isRoundTable && !_isSquare)
                              ? null
                              : BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        "personnes",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  // Les chaises avec des détecteurs d'événements
                  ..._isRoundTable
                      ? _buildRoundTableChairsWithTapDetection()
                      : _buildRectangularTableChairsWithTapDetection(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildRectangularTableChairsWithTapDetection() {
    List<Widget> chairs = [];

    // Chaises du haut (6)
    for (int i = 0; i < 6; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(-125 + i * 50.0, -100),
          child: IgnorePointer(
            ignoring: false,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                print('Chaise haut $i cliquée');
                setState(() {
                  _activeChairs[i] = !_activeChairs[i];
                });
              },
              child: Container(
                width: 40,
                height: 40,
                color: Colors.transparent,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 3,
                      width: 20,
                      decoration: BoxDecoration(
                        color:
                            _activeChairs[i]
                                ? Theme.of(context).colorScheme.appOrange
                                : Colors.grey.withValues(alpha: 0.5),
                      ),
                    ),
                    const SizedBox(height: 1),
                    Container(
                      height: 15,
                      width: 20,
                      decoration: BoxDecoration(
                        color:
                            _activeChairs[i]
                                ? Theme.of(context).colorScheme.appOrange
                                : Colors.grey.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Chaises du bas (6)
    for (int i = 0; i < 6; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(-125 + i * 50.0, 100),
          child: IgnorePointer(
            ignoring: false,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                print('Chaise bas $i cliquée');
                setState(() {
                  _activeChairs[i + 6] = !_activeChairs[i + 6];
                });
              },
              child: Transform.rotate(
                angle: 3.14,
                child: Container(
                  width: 40,
                  height: 40,
                  color: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 3,
                        width: 20,
                        decoration: BoxDecoration(
                          color:
                              _activeChairs[i + 6]
                                  ? Theme.of(context).colorScheme.appOrange
                                  : Colors.grey.withOpacity(0.5),
                        ),
                      ),
                      const SizedBox(height: 1),
                      Container(
                        height: 15,
                        width: 20,
                        decoration: BoxDecoration(
                          color:
                              _activeChairs[i + 6]
                                  ? Theme.of(context).colorScheme.appOrange
                                  : Colors.grey.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Chaises de gauche (3)
    for (int i = 0; i < 3; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(-150, -60 + i * 60.0),
          child: IgnorePointer(
            ignoring: false,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                print('Chaise gauche $i cliquée');
                setState(() {
                  _activeChairs[i + 12] = !_activeChairs[i + 12];
                });
              },
              child: Transform.rotate(
                angle: -1.57,
                child: Container(
                  width: 40,
                  height: 40,
                  color: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 3,
                        width: 20,
                        decoration: BoxDecoration(
                          color:
                              _activeChairs[i + 12]
                                  ? Theme.of(context).colorScheme.appOrange
                                  : Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                      const SizedBox(height: 1),
                      Container(
                        height: 15,
                        width: 20,
                        decoration: BoxDecoration(
                          color:
                              _activeChairs[i + 12]
                                  ? Theme.of(context).colorScheme.appOrange
                                  : Colors.grey.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Chaises de droite (3)
    for (int i = 0; i < 3; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(150, -60 + i * 60.0),
          child: IgnorePointer(
            ignoring: false,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                print('Chaise droite $i cliquée');
                setState(() {
                  _activeChairs[i + 15] = !_activeChairs[i + 15];
                });
              },
              child: Transform.rotate(
                angle: 1.57,
                child: Container(
                  width: 40,
                  height: 40,
                  color: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 3,
                        width: 20,
                        decoration: BoxDecoration(
                          color:
                              _activeChairs[i + 15]
                                  ? Theme.of(context).colorScheme.appOrange
                                  : Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                      const SizedBox(height: 1),
                      Container(
                        height: 15,
                        width: 20,
                        decoration: BoxDecoration(
                          color:
                              _activeChairs[i + 15]
                                  ? Theme.of(context).colorScheme.appOrange
                                  : Colors.grey.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return chairs;
  }

  List<Widget> _buildRoundTableChairsWithTapDetection() {
    final positions = [
      Offset(0, -100), // haut
      Offset(70, -70), // haut-droite
      Offset(100, 0), // droite
      Offset(70, 70), // bas-droite
      Offset(0, 100), // bas
      Offset(-70, 70), // bas-gauche
      Offset(-100, 0), // gauche
      Offset(-70, -70), // haut-gauche
    ];

    final angles = [0.0, 0.785, 1.57, 2.355, 3.14, -2.355, -1.57, -0.785];

    return List.generate(
      8,
      (index) => Transform.translate(
        offset: positions[index],
        child: IgnorePointer(
          ignoring: false,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              print('Chaise $index cliquée');
              setState(() {
                _activeChairs[index] = !_activeChairs[index];
              });
            },
            child: Transform.rotate(
              angle: angles[index],
              child: Container(
                width: 40,
                height: 40,
                color: Colors.transparent,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 3,
                      width: 20,
                      decoration: BoxDecoration(
                        color:
                            _activeChairs[index]
                                ? Theme.of(context).colorScheme.appOrange
                                : Colors.grey.withValues(alpha: 0.5),
                      ),
                    ),
                    const SizedBox(height: 1),
                    Container(
                      height: 15,
                      width: 20,
                      decoration: BoxDecoration(
                        color:
                            _activeChairs[index]
                                ? Theme.of(context).colorScheme.appOrange
                                : Colors.grey.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildRoundTableChairsWithEvents() {
    final positions = [
      Offset(0, -100), // haut
      Offset(70, -70), // haut-droite
      Offset(100, 0), // droite
      Offset(70, 70), // bas-droite
      Offset(0, 100), // bas
      Offset(-70, 70), // bas-gauche
      Offset(-100, 0), // gauche
      Offset(-70, -70), // haut-gauche
    ];

    final angles = [0.0, 0.785, 1.57, 2.355, 3.14, -2.355, -1.57, -0.785];

    return List.generate(
      8,
      (index) => Positioned(
        left: positions[index].dx,
        top: positions[index].dy,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            print('Chaise $index cliquée');
            setState(() {
              _activeChairs[index] = !_activeChairs[index];
            });
          },
          child: Container(
            width: 40,
            height: 40,
            color: Colors.transparent,
            child: Transform.rotate(
              angle: angles[index],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 3,
                    width: 20,
                    decoration: BoxDecoration(
                      color:
                          _activeChairs[index]
                              ? Theme.of(context).colorScheme.appOrange
                              : Colors.grey.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 1),
                  Container(
                    height: 15,
                    width: 20,
                    decoration: BoxDecoration(
                      color:
                          _activeChairs[index]
                              ? Theme.of(context).colorScheme.appOrange
                              : Colors.grey.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildRoundTableChairs() {
    final positions = [
      Offset(0, -100), // haut
      Offset(70, -70), // haut-droite
      Offset(100, 0), // droite
      Offset(70, 70), // bas-droite
      Offset(0, 100), // bas
      Offset(-70, 70), // bas-gauche
      Offset(-100, 0), // gauche
      Offset(-70, -70), // haut-gauche
    ];

    final angles = [0.0, 0.785, 1.57, 2.355, 3.14, -2.355, -1.57, -0.785];

    return List.generate(
      8,
      (index) => Positioned(
        // offset: positions[index],
        // transformHitTests: true,
        left: positions[index].dx + 150, // centrage
        top: positions[index].dy + 150, // centrage
        child: Transform.rotate(
          angle: angles[index],
          transformHitTests: true,
          child: Chaise(
            isActive: _activeChairs[index],
            onTap:
                () => setState(() {
                  print("gggggggg");
                  _activeChairs[index] = !_activeChairs[index];
                }),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildRectangularTableChairs() {
    final List<Widget> chairs = [];

    // Chaises du haut (6)
    for (int i = 0; i < 6; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(-125 + i * 50.0, -100),
          child: Chaise(
            isActive: _activeChairs[i],
            onTap: () => setState(() => _activeChairs[i] = !_activeChairs[i]),
          ),
        ),
      );
    }

    // Chaises du bas (6)
    for (int i = 0; i < 6; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(-125 + i * 50.0, 100),
          child: Transform.rotate(
            angle: 3.14,
            child: Chaise(
              isActive: _activeChairs[i + 6],
              onTap:
                  () => setState(
                    () => _activeChairs[i + 6] = !_activeChairs[i + 6],
                  ),
            ),
          ),
        ),
      );
    }

    // Chaises de gauche (3)
    for (int i = 0; i < 3; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(-170, -60 + i * 60.0),
          child: Transform.rotate(
            angle: -1.57,
            child: Chaise(
              isActive: _activeChairs[i + 12],
              onTap:
                  () => setState(
                    () => _activeChairs[i + 12] = !_activeChairs[i + 12],
                  ),
            ),
          ),
        ),
      );
    }

    // Chaises de droite (3)
    for (int i = 0; i < 3; i++) {
      chairs.add(
        Transform.translate(
          offset: Offset(170, -60 + i * 60.0),
          child: Transform.rotate(
            angle: 1.57,
            child: Chaise(
              isActive: _activeChairs[i + 15],
              onTap:
                  () => setState(
                    () => _activeChairs[i + 15] = !_activeChairs[i + 15],
                  ),
            ),
          ),
        ),
      );
    }

    return chairs;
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
              color:
                  _isExpanded
                      ? Theme.of(context).colorScheme.appBlue
                      : Theme.of(context).colorScheme.appRed,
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
              color: Theme.of(context).colorScheme.appYellow,
              // color: Colors.black,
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
              color: Theme.of(context).colorScheme.appYellow,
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
                  icon: Icon(Icons.chevron_left),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _alignment = Alignment.centerRight;
                    });
                  },
                  icon: Icon(Icons.chevron_right),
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
                color: Theme.of(context).colorScheme.appYellow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: Icon(Icons.rotate_right)),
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
                color: Theme.of(context).colorScheme.appYellow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: Icon(Icons.scale)),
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
                color: Theme.of(context).colorScheme.appYellow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: Icon(Icons.slideshow)),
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
                color: Theme.of(context).colorScheme.appYellow,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(child: Text("Padding", style: TextStyle())),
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
                    color: Theme.of(context).colorScheme.appYellow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(child: Icon(Icons.map)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _toggleTableType() {
    setState(() {
      _isRoundTable = !_isRoundTable;
      _activeChairs = List.generate(_isRoundTable ? 8 : 18, (index) => true);
    });
  }
}

class CustomSlider extends StatefulWidget {
  final int maxValue;

  const CustomSlider({super.key, required this.maxValue});

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  double _currentValue = 0;
  int _activeElements = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Echelle $_activeElements'), // Optionnel: afficher la valeur
        const SizedBox(height: 20),
        Container(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(widget.maxValue, (index) {
              bool isActive = index < _activeElements;
              return GestureDetector(
                onTapDown: (details) {
                  setState(() {
                    _activeElements = index + 1;
                    _currentValue = _activeElements * 10.0;
                  });
                },
                onHorizontalDragUpdate: (details) {
                  setState(() {
                    _currentValue += details.delta.dx;
                    _activeElements = (_currentValue / 10).round().clamp(
                      0,
                      widget.maxValue,
                    );
                  });
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 2),
                  height: ((index + 1) % 5 != 0 || index == 0) ? 11 : 19,
                  width: isActive ? 3 : 1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: isActive ? Colors.orange : Colors.grey,
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
