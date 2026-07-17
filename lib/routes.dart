import 'package:flutter/material.dart';

import 'flutter_screens/buttons.dart';
import 'flutter_screens/cards.dart';
import 'flutter_screens/form.dart';
import 'flutter_screens/gridview.dart';
import 'flutter_screens/images.dart';
import 'flutter_screens/introduction.dart';
import 'flutter_screens/layout.dart';
import 'flutter_screens/list.dart';
import 'flutter_screens/navigation.dart';
import 'flutter_screens/stackWidget.dart';
import 'flutter_screens/themes.dart';
import 'flutter_screens/widgets.dart';
import 'home.dart';
import 'dsa_screens/array.dart';
import 'dsa_screens/arrayPractice.dart';
import 'dsa_screens/factorial.dart';
import 'dsa_screens/factorialPractice.dart';
import 'dsa_screens/linkedList.dart';
import 'dsa_screens/linkedListPractice.dart';
import 'dsa_screens/palindrome.dart';
import 'dsa_screens/palindromePractice.dart';
import 'dsa_screens/queue.dart';
import 'dsa_screens/queuePractice.dart';
import 'dsa_screens/recursion.dart';
import 'dsa_screens/recursionPractice.dart';
import 'dsa_screens/search.dart';
import 'dsa_screens/searchPractice.dart';
import 'dsa_screens/sort.dart';
import 'dsa_screens/sortPractice.dart';
import 'dsa_screens/stack.dart';
import 'dsa_screens/stackPractice.dart';
import 'dsa_screens/string.dart';
import 'dsa_screens/stringPractice.dart';

class AllRoutes{
  static Map<String,WidgetBuilder> routes={

    //Main Screens
    '/home': (context) => const home(),


    //DSA Screens
    '/array': (context) => const array(),
    '/arrayPractice': (context) => const arrayPractice(),
    '/factorial': (context) => const factorial(),
    '/factorialPractice': (context) => const factorialPractice(),
    '/linkedList': (context) => const linkedList(),
    '/linkedListPractice': (context) => const linkedListPractice(),
    '/palindrome': (context) => const palindrome(),
    '/palindromePractice': (context) => const palindromePractice(),
    '/queue': (context) => const queue(),
    '/queuePractice': (context) => const queuePractice(),
    '/recursion': (context) => const recursion(),
    '/recursionPractice': (context) => const recursionPractice(),
    '/search': (context) => const search(),
    '/searchPractice': (context) => const searchPractice(),
    '/sort': (context) => const sort(),
    '/sortPractice': (context) => const sortPractice(),
    '/stack': (context) => const stack(),
    '/stackPractice': (context) => const stackPractice(),
    '/string': (context) => const string(),
    '/stringPractice': (context) => const stringPractice(),


    //Flutter Screens
    '/buttons': (context) => const buttons(),
    '/cards': (context) => const cards(),
    '/form': (context) => const form(),
    '/gridview': (context) => const gridview(),
    '/list': (context) => const list(),
    '/images': (context) => const images(),
    '/introduction': (context) => const introduction(),
    '/layout': (context) => const layout(),
    '/navigation': (context) => const navigation(),
    '/stackWidget': (context) => const stackWidget(),
    '/themes': (context) => const themes(),
    '/widgets': (context) => const widgets(),
  };
}