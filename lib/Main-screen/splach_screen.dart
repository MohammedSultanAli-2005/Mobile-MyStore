import 'package:final_project/FirstForm/first_form.dart';
import 'package:flutter/material.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});

  @override
  Widget build(context) {
    Future.delayed(Duration(seconds: 7), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => FirstForm()));
    });
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: IconButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => FirstForm()));
                },
                icon: Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ],
          title: Row(
            children: [
              ClipOval(
                child: Image.asset(
                  'assets/images/person.jpg',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 10),
              Text('Store'),
            ],
          ),
        ),

        body: SafeArea(
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage('assets/images/background.jfif'),
              ),
            ),

            child: Stack(
              children: [
                SplachScreenSideStoreLeft(),
                SplachScreenSideStoreRight(),

                Center(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      double size = constraints.maxWidth * 0.4;

                      if (size < 500) size = 350;

                      return SizedBox(
                        width: size,
                        height: size,
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/MainPhoto.jfif',
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SplachScreenSideStoreRight extends StatelessWidget {
  const SplachScreenSideStoreRight({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.topRight,
      child: RotatedBox(
        quarterTurns: 1,
        child: Padding(
          padding: const EdgeInsets.only(top: 50, left: 50),
          child: Text(
            'Store',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              color: Color(0xFFFFD700),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class SplachScreenSideStoreLeft extends StatelessWidget {
  const SplachScreenSideStoreLeft({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.topLeft,
      child: RotatedBox(
        quarterTurns: 1,
        child: Padding(
          padding: const EdgeInsets.only(top: 50, left: 50),
          child: Text(
            'Store',
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
              color: Color(0xFFFFD700),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
