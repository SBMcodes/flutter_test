import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _formKey = GlobalKey<FormState>();

  String _pin1 = "", _pin2 = "", _pin3 = "", _pin4 = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Form(
                    key: _formKey,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        FormInput(
                          saved: (val) {
                            _pin1 = val ?? "";
                          },
                        ),
                        FormInput(
                          saved: (val) {
                            _pin2 = val ?? "";
                          },
                        ),
                        FormInput(
                          saved: (val) {
                            _pin3 = val ?? "";
                          },
                        ),
                        FormInput(
                          saved: (val) {
                            _pin4 = val ?? "";
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    String pin = _pin1 + _pin2 + _pin3 + _pin4;
                    print(pin);
                  }
                },
                child: Text("OK"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef FormOnSave = void Function(String?);

class FormInput extends StatelessWidget {
  const FormInput({super.key, required this.saved});

  final FormOnSave saved;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      height: 68,
      child: TextFormField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        obscureText: false,
        inputFormatters: [
          LengthLimitingTextInputFormatter(1),
          FilteringTextInputFormatter.digitsOnly,
        ],
        onChanged: (value) {
          if (value.length == 1) {
            FocusScope.of(context).nextFocus();
          }
        },
        onSaved: saved,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderSide: BorderSide()),
        ),
      ),
    );
  }
}
