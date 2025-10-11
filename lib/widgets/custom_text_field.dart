import 'package:flutter/material.dart';
class CustomTextField extends StatelessWidget {
  final String? hintText;
  Function(String)? onChanged;
  TextInputType? inputType;

  CustomTextField({
    super.key,
    this.hintText,
    this.onChanged,
    this.inputType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: inputType,
      validator: (data){
        if(data!.isEmpty){
          return 'field is required';
        }
        return null;
      },

      decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
        hintText: hintText ,
        hintStyle: TextStyle(color: Colors.black),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
        ),
      ),
    );
  }
}
