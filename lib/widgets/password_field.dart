import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final String? labelText;
  final String? hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final InputBorder? border;
  final EdgeInsetsGeometry? contentPadding;

  const PasswordField({
    super.key,
    this.labelText = 'Password',
    this.hintText = 'Password',
    this.controller,
    this.onChanged,
    this.validator,
    this.border,
    this.contentPadding,
  });

  @override
  PasswordFieldState createState() => PasswordFieldState();
}

class PasswordFieldState extends State<PasswordField> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: TextInputType.visiblePassword,
      validator: widget.validator,
      obscureText: !_isPasswordVisible,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        border: widget.border ?? OutlineInputBorder(),
        contentPadding: widget.contentPadding,
        suffixIcon: IconButton(
          icon: Icon(
            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              _isPasswordVisible = !_isPasswordVisible;
            });
          },
        ),
      ),
    );
  }
}
