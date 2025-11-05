import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/constants.dart';
import 'package:flutter_application_2/data/notifiers.dart';
import 'package:flutter_application_2/views/pages/welcome_page.dart';
import 'package:flutter_application_2/widgets/navbar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyHomePage0());
  // runApp(const MyHomePage());
  // runApp(const MyApp());
}

String titleA = 'Flutter Apphaha';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        // useMaterial3: false
      ),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            backgroundColor: Colors.deepPurple.shade400,
            // title: Text(titleA),
            title: Text('Flutter Demo Home Page'),
            centerTitle: true,
            // leading: Icon(Icons.login, color: Colors.yellow),
            // actions: [
            //   Text('sdfsdfdf'),
            //   Icon(Icons.login)
            // ],
          ),
          drawer: Drawer(
            child: Column(children: [ListTile(title: Text('Logout'))]),
          ),
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
              SizedBox(height: 10),
              FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            destinations: [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
            ],
            onDestinationSelected: (int value) {
              print(value);
            },
            selectedIndex: 1,
          ),
          body: const MyHomePage5(),
        ),
      ),
    );
  }
}

class MyHomePage5 extends StatelessWidget {
  const MyHomePage5({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(height: 300, child: Center(child: Text('Flutter'))),
        ListTile(
          leading: Icon(Icons.join_full),
          tileColor: Colors.red,
          title: Text('dfgdfgfd'),
          trailing: Text('kkkkkk'),
          onTap: () {
            print('Click on object');
          },
        ),
      ],
    );
  }
}

class MyHomePage4 extends StatelessWidget {
  const MyHomePage4({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(50),
      child: Stack(
        children: [
          Image.asset(
            'assets/images/bg1.jpg',
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 300, child: Center(child: Text('Flutter'))),
        ],
      ),
    );
  }
}

class MyHomePage3 extends StatelessWidget {
  const MyHomePage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image.network('https://marketplace.canva.com/EAGT8mv6VSA/2/0/900w/canva-abstract-tranquil-turquoise-blue-fluid-smoke-cloud-shape-phone-wallpaper--jcJGjC9rZw.jpg');
        Image.asset(
          'assets/images/bg1.jpg',
          width: double.infinity,
          height: 200,
          fit: BoxFit.cover,
        ),
        Text('Flutter'),
      ],
    );
  }
}

class MyHomePage2 extends StatelessWidget {
  const MyHomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.black38,
        // width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          // crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.red,
              ),
            ),
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyHomePage1 extends StatelessWidget {
  const MyHomePage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: double.infinity,
        width: double.infinity,
        padding: EdgeInsets.all(50),
        margin: EdgeInsets.all(50),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.red,
        ),
        child: Container(
          height: double.infinity,
          width: double.infinity,
          padding: EdgeInsets.all(50),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Colors.yellow,
          ),
          child: Text(
            'Hello',
            style: TextStyle(color: Colors.black, fontSize: 20),
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  // const MyHomePage({super.key, required this.title});
  // final String title;

  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        // useMaterial3: false
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text('Home Page - Statefull'),
        ),
        body: SafeArea(
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.deepPurple.shade400,
              centerTitle: true,
            ),
            drawer: Drawer(
              child: Column(children: [ListTile(title: Text('Logout'))]),
            ),
            floatingActionButton: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
                SizedBox(height: 10),
                FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
              ],
            ),
            bottomNavigationBar: NavbarWidget(),
            // body: currentIndex == 0
            //     ? Center(child: Text('1'))
            //     : Center(child: Text('2')),
          ),
        ),
      ),
    );
  }
}

class MyHomePage0 extends StatefulWidget {
  const MyHomePage0({super.key});

  // const MyHomePage({super.key, required this.title});
  // final String title;

  @override
  State<MyHomePage0> createState() => _MyHomePage0State();
}

class _MyHomePage0State extends State<MyHomePage0> {
  @override
  void initState() {
    initThemeMode();
    super.initState();
  }

  void initThemeMode() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? repeat = prefs.getBool(KConstants.themeModeKey);
    isDarkModeNotifier.value = repeat ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: isDarkMode ? Brightness.dark : Brightness.light,
            ),
            // useMaterial3: false
          ),
          // home: WidgetTree(),
          home: WelcomePage(),
        );
      },
    );
  }
}
