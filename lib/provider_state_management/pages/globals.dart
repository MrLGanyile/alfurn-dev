//import 'package:firebase_phone_auth_handler/firebase_phone_auth_handler.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

import '../../main.dart';

final firestore = FirebaseFirestore.instance;
final functions = FirebaseFunctions.instance;
final auth = FirebaseAuth.instance;
final reference =
    FirebaseStorage
        //.instance.ref();
        .instanceFor(bucket: "gs://alco-dev-15405.firebasestorage.app")
        // .instanceFor(bucket: "gs://alcoholic-expressions.appspot.com/")
        .ref();

double listTileText1FontSize = 16;
double listTileText2FontSize = 14;

Future<String> findFullURL(String imageURL) async {
  return await reference.child(imageURL).getDownloadURL();
}

Color backgroundResourcesColor = Colors.black;
double blueIconsSize = 30;

Widget getCircularProgressBar() =>
    Center(child: CircularProgressIndicator(color: backgroundResourcesColor));

void getSnapbar(BuildContext context, message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.black,
      content: Text(
        message,
        style: TextStyle(fontSize: 16, color: Colors.amber),
      ),
    ),
  );
}

bool containsPlusAndNumbersOnly(String phoneNumber) {
  if (phoneNumber[0] != '+' || phoneNumber[1] != '2' || phoneNumber[2] != '7') {
    return false;
  }
  for (var charIndex = 3; charIndex < phoneNumber.length; charIndex++) {
    if (!(phoneNumber[charIndex] == '0' ||
        phoneNumber[charIndex] == '1' ||
        phoneNumber[charIndex] == '2' ||
        phoneNumber[charIndex] == '3' ||
        phoneNumber[charIndex] == '4' ||
        phoneNumber[charIndex] == '5' ||
        phoneNumber[charIndex] == '6' ||
        phoneNumber[charIndex] == '7' ||
        phoneNumber[charIndex] == '8' ||
        phoneNumber[charIndex] == '9')) {
      return false;
    }
  }
  return true;
}

bool isValidPhoneNumber(String phoneNumber) {
  return phoneNumber.isNotEmpty &&
      phoneNumber.length == 12 &&
      containsPlusAndNumbersOnly(phoneNumber) &&
      (phoneNumber.startsWith('+276') ||
          phoneNumber.startsWith('+277') ||
          phoneNumber.startsWith('+278'));
}

Widget retrieveTextField(
  String description,
  TextEditingController controller, {
  Color? color,
  IconData? iconData,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 15),
    child: TextField(
      maxLines: 10,
      minLines: 1,
      style: TextStyle(color: MyApplication.scaffoldBodyColor),
      cursorColor: MyApplication.scaffoldBodyColor,
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: iconData == null
            ? null
            : Icon(iconData, color: MyApplication.logoColor1),
        labelText: description,
        helperMaxLines: 10,
        labelStyle: TextStyle(
          fontSize: 14,
          color: color == null
              ? MyApplication.logoColor1
              : MyApplication.logoColor2,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: color == null
                ? MyApplication.logoColor1
                : MyApplication.logoColor2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: MyApplication.logoColor1),
        ),
      ),
      obscureText: false,
    ),
  );
}

class Globals {
  const Globals._();

  //static final auth = FirebaseAuth.instance;

  //static User? get firebaseUser => auth.currentUser;

  static final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
}
