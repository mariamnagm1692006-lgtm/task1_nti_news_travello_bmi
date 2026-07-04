import 'package:flutter/cupertino.dart';

class TabButton extends StatelessWidget {
  const TabButton({
    super.key,
    required this.title,
    required this.titleColor,
    required this.containerColor,
  });
  final String title;
  final Color titleColor;
  final Color containerColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 154,
      height: 42,
      decoration: BoxDecoration(
        color: containerColor,
        border: Border.all(color: Color(0xffF3201E), width: 2),
      ),
      padding: EdgeInsets.all(12),
      child: Text(
        title,
        textAlign: .center,
        style: TextStyle(color: titleColor, fontSize: 16, fontWeight: .w600),
      ),
    );
  }
}
