import 'package:flutter/material.dart';
import 'package:task1_nti_news_travello_bmi/bmi/screens/result_screen.dart';


import '../models/bmi_model.dart';


ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

class HomeScreenBmi extends StatefulWidget {
  HomeScreenBmi({super.key});

  static String routeName = 'HomeScreenBmi';

  @override
  State<HomeScreenBmi> createState() => _HomeScreenBmiState();
}

class _HomeScreenBmiState extends State<HomeScreenBmi> {
  @override
  bool isDarkMode = true;
  bool isFemale = true;
  double hight = 150;
  int weight = 80;
  int age = 23;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Switch(
          value: isDarkMode,
          onChanged: (value) {
            isDarkMode = value;
            setState(() {
              themeNotifier.value = isDarkMode
                  ? ThemeMode.dark
                  : ThemeMode.light;
            });
          },
        ),
        title: Text('BMI Calculator'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: GenderWidget(
                      imagePath: "assets/images/material-symbols_male.png",
                      title: 'Male',

                      isSelected: isFemale == false,
                      onTap: () {
                        isFemale = false;
                        setState(() {});
                      },
                    ),
                  ),

                  Expanded(
                    child: GenderWidget(
                      imagePath: "assets/images/material-symbols_female.png",
                      title: 'Female',

                      isSelected: isFemale == true,
                      onTap: () {
                        isFemale = true;
                        setState(() {});
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Height', style: TextTheme.of(context).bodySmall),
                    Text.rich(
                      TextSpan(
                        text: hight.round().toString(),
                        style: TextTheme.of(context).bodyLarge,
                        children: [
                          TextSpan(
                            text: 'cm',
                            style: TextTheme.of(context).displayLarge,
                          ),
                        ],
                      ),
                    ),
                    Slider(
                      value: hight,
                      onChanged: (value) {
                        hight = value;
                        setState(() {});
                        print(value);
                      },
                      min: 50,
                      max: 200,
                      activeColor: Theme.of(context).splashColor,
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: InfoUserWidget(
                      heroTag1: 'Weight1',
                      heroTag2: 'Weight2',
                      title: 'Weight',
                      value: weight,
                      addOnPressed: () {
                        if (weight >= 0) {
                          weight++;
                          setState(() {});
                        }
                      },
                      removeOnPressed: () {
                        if (weight > 0) {
                          weight--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: InfoUserWidget(
                      heroTag1: 'age1',
                      heroTag2: 'age2',
                      title: 'Age',
                      value: age,
                      addOnPressed: () {
                        if (age >= 0) {
                          age++;
                          setState(() {});
                        }
                      },
                      removeOnPressed: () {
                        if (age > 0) {
                          age--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        onPressed: () {
          var bmiModel = BmiModel(
            age: age,
            isFemale: isFemale,
            hight: hight,
            weight: weight,
          );
          Navigator.of(
            context,
          ).pushNamed(ResultScreen.routeName, arguments: bmiModel);
        },
        color: Theme.of(context).splashColor,
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Text(
            'Calculate',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Color(0xffffffff)),
          ),
        ),
      ),
    );
  }
}

class GenderWidget extends StatelessWidget {
  GenderWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.onTap,
    required this.isSelected,
  });
  String imagePath;
  String title;
  bool isSelected;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).cardColor
              : Theme.of(context).primaryColor,

          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).splashColor
                : Theme.of(context).primaryColor,
          ),
        ),
        child: Column(
          children: [
            Image.asset(
              imagePath,
              color: isSelected
                  ? Theme.of(context).splashColor
                  : (Theme.of(context).brightness == Brightness.dark
                  ? Color(0xffffffff)
                  : Color(0xff8B8C9E)),
            ),
            Text(title, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class InfoUserWidget extends StatelessWidget {
  InfoUserWidget({
    super.key,
    required this.title,
    required this.value,
    required this.addOnPressed,
    required this.removeOnPressed,
    required this.heroTag1,
    required this.heroTag2,
  });
  String title;
  int value;
  String heroTag1;
  String heroTag2;
  void Function()? addOnPressed;
  void Function()? removeOnPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).primaryColor,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(title, style: TextTheme.of(context).bodySmall),

          Text(
            value.toString(),
            style: TextTheme.of(context).bodyLarge?.copyWith(fontWeight: .w700),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              FloatingActionButton(
                heroTag: heroTag1,
                onPressed: addOnPressed,
                backgroundColor: Theme.of(
                  context,
                ).textTheme.bodySmall?.color?.withOpacity(0.1),
                shape: CircleBorder(),
                child: Icon(Icons.add),
              ),
              FloatingActionButton(
                heroTag: heroTag2,
                onPressed: removeOnPressed,
                backgroundColor: Theme.of(
                  context,
                ).textTheme.bodySmall?.color?.withOpacity(0.1),
                shape: CircleBorder(),
                child: Icon(Icons.remove),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
