import 'package:flutter/material.dart';

class PollProvider extends ChangeNotifier {
  int dmk = 40;
  int aiadmk = 30;
  int bjp = 20;

  void vote(String party) {
    if (party == "DMK") dmk++;
    if (party == "AIADMK") aiadmk++;
    if (party == "BJP") bjp++;
    notifyListeners();
  }

  int get total => dmk + aiadmk + bjp;
}
